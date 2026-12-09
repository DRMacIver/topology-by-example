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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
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
private theorem fact0 : ¬(PreconnectedSpace (sp4)) :=
  have _h2 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h3 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h6 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h7 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact2 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact3 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic65 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ Shared01.fact76 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact106 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact99 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ Shared01.fact74 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact97 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact16 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact17 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact18 : ¬(CompactSpace (sp4)) :=
  propLogic65 _ _ _ fact17 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact22 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact86 fact21 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact87 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact24 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact25 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact26 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact27 : T2Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact28 : T1Space TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic27 _ _ _ _ fact24 fact28 fact30 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic70 _ _ _ Shared01.fact78 fact31 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h62 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h63 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic202 _ _ _ Shared01.fact83 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact35 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact36 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic20 _ _ _ fact26 fact35 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact37 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic21 _ _ _ fact26 fact36 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared01.fact65 fact37 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact39 : T2Space (sp4) :=
  propLogic79 _ _ _ Shared01.fact85 fact27 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact40 : BaireSpace TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteCage)))
private theorem fact41 : BaireSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact51 fact40 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact42 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic108 _ _ _ _ _ _ fact22 fact38 fact39 fact41 fact20 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact43 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact45 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ Shared01.fact75 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h90 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h87 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact38 fact45 h90
  exact h87
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact71 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact70 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact67 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact50 fact25 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact100 fact36 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact53 : ¬(PreconnectedSpace (sp3)) :=
  have _h104 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  have _h105 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h108 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  have _h109 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact55 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact56 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic85 _ _ _ fact55 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact57 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic83 _ _ _ Shared00.fact252 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact59 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic85 _ _ _ fact60 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact62 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact63 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic85 _ _ _ fact62 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact64 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact65 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic85 _ _ _ fact64 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact66 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact67 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact68 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact69 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic29 _ _ _ fact66 fact68 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic85 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact72 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact73 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic23 _ _ _ fact72 fact69 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic85 _ _ _ fact73 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact75 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact76 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact77 : ¬(DiscreteTopology (sp3)) :=
  propLogic85 _ _ _ fact76 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact78 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact79 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic85 _ _ _ fact78 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact80 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact54 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact81 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact82 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact83 : ¬(CompactSpace (sp3)) :=
  propLogic85 _ _ _ fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact84 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact85 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic85 _ _ _ fact84 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact87 : SigmaCompactSpace (sp3) :=
  propLogic84 _ _ _ fact86 Shared00.fact249 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact89 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact90 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact91 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h170 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact92 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic90 _ _ _ _ _ fact88 fact89 fact86 fact91 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic85 _ _ _ fact92 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact94 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic86 _ _ _ Shared00.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic183 _ _ _ _ _ _ _ _ _ _ _ _ _ fact76 Shared00.fact253 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact97 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic20 _ _ _ fact72 fact97 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact99 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic21 _ _ _ fact72 fact98 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact100 : SecondCountableTopology (sp3) :=
  propLogic84 _ _ _ fact99 Shared00.fact245 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact101 : T2Space (sp3) :=
  propLogic84 _ _ _ fact88 Shared00.fact250 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact102 : BaireSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ Shared00.fact243 Shared00.fact246 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PolCompactum)))
private theorem fact103 : BaireSpace (sp3) :=
  propLogic84 _ _ _ fact89 fact102 («conditional_rule.sum-baire» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic108 _ _ _ _ _ _ fact87 fact100 fact101 fact103 fact85 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic85 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h203 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h200 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact100 fact109 h203
  exact h200
private theorem fact111 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic83 _ _ _ Shared00.fact248 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact112 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared00.fact247 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact113 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared00.fact242 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact114 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact115 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact116 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact117 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact118 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact119 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic47 _ _ _ _ _ fact86 fact116 fact117 fact118 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact120 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact121 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic22 _ _ _ _ fact120 fact99 fact116 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact122 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic19 _ _ _ _ fact99 fact115 fact121 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact123 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic84 _ _ _ fact122 Shared00.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact124 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic84 _ _ _ fact71 Shared00.fact241 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact125 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic84 _ _ _ fact98 Shared00.fact254 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact126 : ¬(PreconnectedSpace (sp1)) :=
  have _h233 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h234 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h237 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h238 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact128 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact129 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact130 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact131 : LocallyConnectedSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact51 fact130 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic85 _ _ _ Shared03.fact46 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact134 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact64 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact136 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact61 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact65 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact67 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact62 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact140 : ¬(DiscreteTopology (sp1)) :=
  propLogic85 _ _ _ Shared03.fact44 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact141 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact58 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact142 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact144 : ¬(CompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact36 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact145 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact146 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact147 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact146 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact148 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact149 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact148 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact57 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact151 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic72 _ _ fact151 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic110 _ _ _ Shared03.fact47 fact152 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h285 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h286 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic130 _ _ _ Shared03.fact50 fact151 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact156 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact157 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic156 _ _ _ _ _ _ _ _ _ _ Shared03.fact63 fact157 Shared03.fact50 fact151 Shared03.fact40 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ Shared03.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact161 : SecondCountableTopology (sp1) :=
  propLogic84 _ _ _ Shared03.fact48 fact156 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic85 _ _ _ Shared03.fact45 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h303 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h298 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact161 fact162 h303
  exact h298
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact43 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact165 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic85 _ _ _ Shared03.fact42 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact167 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact41 fact166 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact169 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact170 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact171 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact172 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic19 _ _ _ _ fact156 fact171 fact166 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact173 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact66 fact172 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact34 fact168 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact175 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic84 _ _ _ Shared03.fact63 fact157 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact176 : ¬(PreconnectedSpace (sp0)) :=
  have h326 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  let : Nonempty TopologyByExample.DisjointCubes := h326
  have _h325 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  have _h327 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact177 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h331 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  let : Nonempty TopologyByExample.DisjointCubes := h331
  have _h330 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  have _h332 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact178 : LocallyConnectedSpace (sp0) :=
  propLogic84 _ _ _ Shared02.fact393 fact130 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact180 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact181 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic83 _ _ _ fact180 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact183 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic25 _ _ _ fact129 fact183 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact185 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact184 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact186 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact186 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact188 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact189 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact188 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact190 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact191 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact192 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact193 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact194 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact195 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic29 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ _ fact156 fact148 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic83 _ _ _ fact197 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact199 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ fact183 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic83 _ _ _ fact200 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact202 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact204 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ fact193 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact205 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact146 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact206 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact148 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic85 _ _ _ Shared02.fact401 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact208 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic153 _ _ _ Shared02.fact388 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact388 fact183 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic156 _ _ _ _ _ _ _ _ _ _ Shared02.fact403 fact157 Shared02.fact390 fact151 Shared02.fact380 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact214 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic114 _ _ _ fact213 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact215 : SecondCountableTopology (sp0) :=
  propLogic84 _ _ _ Shared02.fact402 fact156 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic83 _ _ _ fact216 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h407 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h402 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact215 fact217 h407
  exact h402
private theorem fact219 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic85 _ _ _ Shared02.fact386 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact220 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic85 _ _ _ Shared02.fact387 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact221 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic84 _ _ _ Shared02.fact383 fact166 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact222 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic84 _ _ _ Shared02.fact411 fact172 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact223 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic84 _ _ _ Shared02.fact375 fact168 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact224 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic84 _ _ _ Shared02.fact403 fact157 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact225 : ¬(PreconnectedSpace (sp5)) :=
  have h422 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h422
  have h423 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h423
  have _h421 : Nonempty (ℝ × ℝ) := inferInstance
  have _h424 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h428 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h428
  have h429 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h429
  have _h427 : Nonempty (ℝ × ℝ) := inferInstance
  have _h430 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact227 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic65 _ _ _ fact55 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact228 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact229 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact229 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic65 _ _ _ fact60 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic65 _ _ _ fact62 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic65 _ _ _ fact64 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic65 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic65 _ _ _ fact73 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact236 : ¬(DiscreteTopology (sp5)) :=
  propLogic65 _ _ _ fact76 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact237 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic65 _ _ _ fact78 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact238 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact239 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact240 : ¬(CompactSpace (sp5)) :=
  propLogic65 _ _ _ fact82 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact241 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic65 _ _ _ fact84 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact242 : SigmaCompactSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact227 fact86 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact243 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic65 _ _ _ fact92 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact244 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic27 _ _ _ _ fact66 fact117 fact91 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact245 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic70 _ _ _ Shared00.fact204 fact244 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact246 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h472 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h472
  have h473 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h473
  have _h471 : Nonempty (ℝ × ℝ) := inferInstance
  have _h474 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic202 _ _ _ Shared00.fact210 fact55 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact247 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact248 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared03.fact404 fact99 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact249 : T2Space (ℝ × ℝ) :=
  propLogic37 _ _ Shared03.fact289 Shared03.fact289 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact250 : T2Space (sp5) :=
  propLogic79 _ _ _ fact249 fact88 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact251 : TopologyByExample.KCSpace ℝ :=
  propLogic0 _ _ Shared03.fact289 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
private theorem fact252 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
private theorem fact253 : BaireSpace (ℝ × ℝ) :=
  have _h491 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h492 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic222 _ _ _ _ _ Shared03.fact254 Shared03.fact278 fact252 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
private theorem fact254 : BaireSpace (sp5) :=
  propLogic79 _ _ _ fact253 fact89 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic108 _ _ _ _ _ _ fact242 fact248 fact250 fact254 fact241 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact257 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic68 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact258 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic65 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h503 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h500 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact248 fact258 h503
  exact h500
private theorem fact260 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic69 _ _ _ Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact261 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared03.fact384 fact120 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact262 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared03.fact374 fact121 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact263 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared03.fact419 fact122 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact264 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ Shared03.fact361 fact71 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact265 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ Shared03.fact406 fact98 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact266 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact267 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact268 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact269 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact270 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact274 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact275 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic25 _ _ _ fact269 fact275 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact277 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact278 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact279 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact280 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact281 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact282 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic24 _ _ _ fact280 fact281 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact283 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact284 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic8 _ _ _ fact279 fact283 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact285 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact286 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact287 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact288 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic30 _ _ _ _ fact285 fact287 fact277 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact289 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact290 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact291 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact292 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact293 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic21 _ _ _ fact280 fact292 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic13 _ _ _ fact286 fact292 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact295 : BaireSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact296 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
private theorem fact297 : ¬(Subsingleton TopologyByExample.HyperbolicRegion) :=
  have _h558 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact298 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  propLogic90 _ _ _ _ _ fact287 fact295 fact293 fact297 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact299 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact300 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact302 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact303 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h566 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * - 
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h565 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact279 fact303 h566
  exact h565
private theorem fact305 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact306 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact307 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic22 _ _ _ _ fact305 fact279 fact306 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact308 : PerfectlyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact309 : CompletelyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact310 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic19 _ _ _ _ fact279 fact309 fact307 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact311 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact312 : ¬(PreconnectedSpace (sp2)) :=
  have h581 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h581
  have h582 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h582
  have _h580 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h583 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact313 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h587 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h587
  have h588 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h588
  have _h586 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h589 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact314 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic83 _ _ _ fact55 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact315 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact316 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic85 _ _ _ Shared02.fact213 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact317 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact316 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ fact60 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact319 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ fact62 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact320 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ fact64 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic83 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact322 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic83 _ _ _ fact73 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact323 : ¬(DiscreteTopology (sp2)) :=
  propLogic83 _ _ _ fact76 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact324 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic83 _ _ _ fact78 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact325 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact326 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact327 : ¬(CompactSpace (sp2)) :=
  propLogic83 _ _ _ fact82 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact328 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact84 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact329 : SigmaCompactSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact234 fact86 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact330 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact92 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic110 _ _ _ Shared02.fact214 fact244 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h629 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h629
  have h630 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h630
  have _h628 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h631 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  propLogic196 _ _ _ _ _ Shared02.fact222 fact84 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact334 : SecondCountableTopology (sp2) :=
  propLogic84 _ _ _ Shared02.fact230 fact99 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact335 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ Shared03.fact167 Shared02.fact164 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact336 : T2Space (sp2) :=
  propLogic84 _ _ _ fact335 fact88 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact337 : BaireSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  have _h644 : Nonempty (ℕ → Bool) := inferInstance
  have _h645 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic161 _ _ _ _ _ _ _ Shared03.fact192 Shared02.fact221 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact338 : BaireSpace (sp2) :=
  propLogic84 _ _ _ fact337 fact89 («conditional_rule.sum-baire» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact339 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic108 _ _ _ _ _ _ fact329 fact334 fact336 fact338 fact328 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact340 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact341 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic114 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic83 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h656 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h653 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact334 fact342 h656
  exact h653
private theorem fact344 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact195 fact119 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact345 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact201 fact120 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact346 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact192 fact121 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact347 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact243 fact122 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact158 fact71 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact349 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact232 fact98 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact350 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared03.fact153 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact351 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic102 _ _ _ Shared03.fact175 fact350 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
private theorem fact352 : ¬(PreconnectedSpace (sp8)) :=
  have _h674 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h675 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic83 _ _ _ fact351 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact354 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h680 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h681 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic83 _ _ _ fact353 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(LocallyConnectedSpace (sp8)) :=
  have _h684 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h685 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic83 _ _ _ Shared02.fact134 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic111 _ _ _ Shared00.fact92 Shared02.fact141 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact358 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h692 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h693 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h696 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h697 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h700 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h701 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h704 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h705 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h708 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h709 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ _ Shared00.fact105 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact363 : ¬(DiscreteTopology (sp8)) :=
  have _h712 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic67 _ _ Shared03.fact336 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h715 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h716 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic112 _ _ _ Shared00.fact103 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  have _h719 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h720 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact329 Shared03.fact160 Shared03.fact206 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(ContractibleSpace (sp8)) :=
  propLogic85 _ _ _ Shared00.fact78 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic112 _ _ _ Shared00.fact93 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(CompactSpace (sp8)) :=
  have _h727 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h728 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic83 _ _ _ Shared03.fact153 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(LocallyCompactSpace (sp8)) :=
  have _h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h732 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic114 _ _ _ Shared03.fact170 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : SigmaCompactSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact344 Shared03.fact161 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic110 _ _ _ Shared00.fact102 Shared03.fact195 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic85 _ _ _ Shared03.fact337 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : T2Space (sp8) :=
  propLogic13 _ _ _ Shared03.fact346 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic115 _ _ _ _ fact373 fact369 fact371 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact375 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact376 : SecondCountableTopology (sp8) :=
  propLogic13 _ _ _ Shared03.fact319 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact309 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : BaireSpace (sp8) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp8)))
private theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic108 _ _ _ _ _ _ fact370 fact376 fact373 fact378 fact369 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact380 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact381 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h757 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h758 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic112 _ _ _ Shared00.fact104 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h761 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h762 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic116 _ _ _ _ _ Shared03.fact307 Shared00.fact97 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h765 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h766 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic112 _ _ _ Shared03.fact325 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact384 : RegularSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact320 Shared02.fact136 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : T1Space (sp8) :=
  propLogic13 _ _ _ Shared03.fact347 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic47 _ _ _ _ _ fact370 fact384 fact385 fact365 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp8)))
private theorem fact387 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp8)))
private theorem fact388 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact321 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact306 Shared03.fact148 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : PerfectlyNormalSpace (sp8) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact391 : CompletelyNormalSpace (sp8) :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp8)))
private theorem fact392 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic19 _ _ _ _ fact376 fact391 fact388 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp8)))
private theorem fact393 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic13 _ _ _ Shared03.fact318 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact394 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic31 _ _ _ fact88 fact60 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact395 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact396 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact397 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact398 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact397 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact399 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic46 _ _ _ _ _ fact66 fact99 fact89 fact397 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact400 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h801 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * - 
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h800 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact66 fact55 h801
  exact h800
private theorem fact402 : ¬(PreconnectedSpace (sp6)) :=
  have _h803 : Nonempty (ℕ → Bool) := inferInstance
  have _h804 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic69 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact403 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h807 : Nonempty (ℕ → Bool) := inferInstance
  have _h808 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic69 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic133 _ _ _ Shared00.fact59 Shared02.fact141 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact405 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact406 : T0Space TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared03.fact147 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact407 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic57 _ _ _ Shared03.fact175 fact406 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact408 : TotallySeparatedSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact65 fact407 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact409 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared03.fact206 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact410 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact53 fact409 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact411 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h825 : Nonempty (ℕ → Bool) := inferInstance
  have _h826 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact330 Shared03.fact160 Shared03.fact206 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact412 : ¬(ContractibleSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact413 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic66 _ _ _ Shared00.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact414 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic115 _ _ _ _ Shared03.fact169 Shared03.fact171 Shared03.fact196 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h3 := h3))
private theorem fact415 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact414 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact416 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact417 : T1Space (sp6) :=
  propLogic33 _ _ _ Shared03.fact312 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h841 : (ZeroDimensionalSpace (sp6)) → (SecondCountableTopology (sp6)) → (T1Space (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp6
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp6) := h1
      let : SecondCountableTopology (sp6) := h2
      let : T1Space (sp6) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)
    have h838 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic89 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) (T1Space (sp6)) (ZeroDimensionalSpace (sp6)) Shared03.fact182 Shared03.fact166 fact417 h841
    exact h838
private theorem fact419 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic89 _ _ _ _ Shared03.fact182 Shared03.fact166 fact417 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp6)))
private theorem fact420 : ¬(PreconnectedSpace (sp7)) :=
  have _h845 : Nonempty (ℕ → Bool) := inferInstance
  have _h846 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact421 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h849 : Nonempty (ℕ → Bool) := inferInstance
  have _h850 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact422 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact423 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact424 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact423 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact425 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact208 Shared03.fact209 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact426 : TotallyDisconnectedSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact204 Shared03.fact206 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : TotallySeparatedSpace (sp7) :=
  propLogic79 _ _ _ Shared00.fact65 fact407 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ZeroDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact181 Shared03.fact175 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact429 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact199 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact430 : ¬(DiscreteTopology (sp7)) :=
  propLogic69 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact431 : TopologyByExample.PunctiformSpace (sp7) :=
  propLogic79 _ _ _ Shared00.fact53 fact409 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic79 _ _ _ Shared03.fact330 Shared02.fact132 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact421 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact434 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact420 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact435 : ¬(CompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact153 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact170 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : SigmaCompactSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact159 Shared03.fact161 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact439 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic82 _ _ _ Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact440 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic150 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact184 Shared02.fact133 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact441 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact442 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic168 _ _ _ _ _ _ _ Shared03.fact163 Shared03.fact165 Shared03.fact147 Shared02.fact129 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact444 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact197 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : SecondCountableTopology (sp7) :=
  propLogic79 _ _ _ Shared03.fact163 Shared03.fact165 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : T1Space (sp7) :=
  propLogic79 _ _ _ Shared03.fact312 Shared03.fact205 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h903 : (ZeroDimensionalSpace (sp7)) → (SecondCountableTopology (sp7)) → (T1Space (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp7
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp7) := h1
      let : SecondCountableTopology (sp7) := h2
      let : T1Space (sp7) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)
    have h898 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic89 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) (T1Space (sp7)) (ZeroDimensionalSpace (sp7)) fact428 fact445 fact446 h903
    exact h898
private theorem fact448 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic89 _ _ _ _ Shared03.fact175 Shared03.fact165 Shared03.fact205 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
private theorem fact449 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic79 _ _ _ Shared03.fact173 fact448 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact450 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact323 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact451 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact327 Shared02.fact130 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact452 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact174 Shared03.fact176 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact453 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact354 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact145 Shared03.fact149 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic79 _ _ _ Shared03.fact201 Shared03.fact202 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared03.fact148 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact457 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic63 _ _ _ _ fact456 Shared03.fact147 Shared03.fact153 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact458 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared03.fact153 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic223 _ _ _ _ fact457 Shared03.fact147 fact458 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact460 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact461 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact462 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact463 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact464 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact465 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact463 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h937 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h936 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic89 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) Shared03.fact175 Shared03.fact165 Shared03.fact205 h937
    exact h936
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact0, fact1, fact3, fact4, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact5, fact14, fact15, fact18, fact20, fact22, fact23, fact32, fact33, fact34, fact42, fact43, fact44, fact46, fact45, fact47, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact5) (dec_false fact14) (dec_false fact15) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_false fact23) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact51, fact52⟩, realises9⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact53, fact54, fact56, fact57, fact59, fact61, fact63, fact65, fact70, fact74, fact77, fact79, fact58, fact80, fact81, fact83, fact85, fact87, fact93, fact94, fact95, fact96, fact104, fact105, fact107, fact110, fact109, fact111, fact112, fact113, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact70) (dec_false fact74) (dec_false fact77) (dec_false fact79) (dec_false fact58) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_true fact87) (dec_false fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact110) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact124, fact125⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact126, fact127, fact131, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact133, fact142, fact143, fact144, fact147, fact149, fact150, fact153, fact154, fact155, fact158, fact159, fact160, fact163, fact162, fact164, fact165, fact167, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact126) (dec_false fact127) (dec_true fact131) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact133) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact163) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_true fact167) (dec_true fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact174, fact175⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact176, fact177, fact178, fact179, fact182, fact185, fact187, fact189, fact196, fact198, fact199, fact201, fact181, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact214, fact218, fact217, fact219, fact220, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact181) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_false fact218) (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact223, fact224⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact229, fact238, fact239, fact240, fact241, fact242, fact243, fact245, fact246, fact247, fact255, fact256, fact257, fact259, fact258, fact260, fact261, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact229) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact259) (dec_false fact258) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact264, fact265⟩, realises71⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact266, fact267, fact270, fact271, fact273, fact276, fact277, fact278, fact282, fact284, fact275, fact288, fact272, fact289, fact290, fact291, fact285, fact293, fact298, fact296, fact299, fact300, fact274, fact301, fact302, fact304, fact303, fact281, fact305, fact307, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact266) (dec_false fact267) (dec_true fact270) (dec_false fact271) (dec_false fact273) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact282) (dec_false fact284) (dec_false fact275) (dec_false fact288) (dec_false fact272) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact285) (dec_true fact293) (dec_false fact298) (dec_false fact296) (dec_false fact299) (dec_false fact300) (dec_false fact274) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact303) (dec_false fact281) (dec_true fact305) (dec_true fact307) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact294, fact311⟩, realises75⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact312, fact313, fact314, fact315, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact316, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact339, fact340, fact341, fact343, fact342, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact316) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact342) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact348, fact349⟩, realises106⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact352, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact374, fact375, fact379, fact380, fact381, fact382, fact383, fact386, fact387, fact388, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact352) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_true fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact377, fact393⟩, realises108⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact66, fact67, fact55, fact394, fact395, fact60, fact62, fact64, fact69, fact73, fact76, fact78, fact118, fact396, fact90, fact82, fact84, fact86, fact92, fact244, fact397, fact398, fact399, fact400, fact106, fact401, fact108, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact66) (dec_false fact67) (dec_false fact55) (dec_false fact394) (dec_false fact395) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact69) (dec_false fact73) (dec_false fact76) (dec_false fact78) (dec_true fact118) (dec_false fact396) (dec_false fact90) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_false fact92) (dec_false fact244) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact106) (dec_false fact401) (dec_false fact108) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact71, fact98⟩, realises109⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact402, fact403, Shared03.fact191, fact404, fact405, Shared03.fact210, Shared03.fact207, fact408, Shared03.fact182, Shared03.fact200, Shared03.fact185, fact410, fact411, fact412, fact413, Shared03.fact154, Shared03.fact171, Shared03.fact162, Shared03.fact196, Shared03.fact189, fact414, fact415, Shared03.fact172, fact416, Shared03.fact198, fact418, fact419, Shared03.fact183, Shared03.fact186, Shared03.fact177, Shared03.fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact402) (dec_false fact403) (dec_false Shared03.fact191) (dec_false fact404) (dec_false fact405) (dec_true Shared03.fact210) (dec_true Shared03.fact207) (dec_true fact408) (dec_true Shared03.fact182) (dec_false Shared03.fact200) (dec_false Shared03.fact185) (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false Shared03.fact154) (dec_false Shared03.fact171) (dec_true Shared03.fact162) (dec_false Shared03.fact196) (dec_false Shared03.fact189) (dec_false fact414) (dec_false fact415) (dec_false Shared03.fact172) (dec_false fact416) (dec_false Shared03.fact198) (dec_true fact418) (dec_true fact419) (dec_true Shared03.fact183) (dec_true Shared03.fact186) (dec_true Shared03.fact177) (dec_true Shared03.fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared03.fact150, Shared03.fact203⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact447, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact447) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_true fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact454, fact455⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨fact351, fact353, Shared02.fact134, fact459, fact457, Shared03.fact209, Shared03.fact206, fact407, Shared03.fact175, Shared03.fact147, Shared02.fact129, fact409, Shared02.fact132, fact460, fact461, Shared03.fact153, Shared03.fact170, Shared03.fact161, Shared03.fact195, Shared02.fact133, fact462, fact463, fact464, fact465, Shared02.fact137, fact466, fact448, Shared02.fact128, Shared02.fact130, Shared03.fact176, Shared02.fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false fact351) (dec_false fact353) (dec_false Shared02.fact134) (dec_false fact459) (dec_false fact457) (dec_true Shared03.fact209) (dec_true Shared03.fact206) (dec_true fact407) (dec_true Shared03.fact175) (dec_true Shared03.fact147) (dec_false Shared02.fact129) (dec_true fact409) (dec_true Shared02.fact132) (dec_false fact460) (dec_false fact461) (dec_false Shared03.fact153) (dec_false Shared03.fact170) (dec_true Shared03.fact161) (dec_false Shared03.fact195) (dec_true Shared02.fact133) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false Shared02.fact137) (dec_true fact466) (dec_true fact448) (dec_true Shared02.fact128) (dec_true Shared02.fact130) (dec_true Shared03.fact176) (dec_true Shared02.fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared03.fact149, Shared03.fact202⟩, realises168⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
