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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic3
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
private noncomputable abbrev sp1 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp2 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp3 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := (Circle) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := (Circle) ⊕ (TopologyByExample.MetricFan)
private theorem fact0 : ¬(PreconnectedSpace (sp2)) :=
  have _h2 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h3 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h6 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h7 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact2 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact3 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact118 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact117 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact119 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact121 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact19 : ¬(DiscreteTopology (sp2)) :=
  propLogic55 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact25 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic24 _ _ fact24 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact26 : ¬(CompactSpace (sp2)) :=
  propLogic48 _ _ _ fact25 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact27 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic48 _ _ _ fact24 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact28 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact29 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic52 _ _ Shared03.fact84 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact30 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact31 : SigmaCompactSpace (sp2) :=
  propLogic79 _ _ _ fact29 fact30 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact32 : T2Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact101 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact87 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact34 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact35 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact36 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact32 fact34 fact29 fact35 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact38 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact91 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact39 : T1Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact40 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact41 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact38 fact39 fact40 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact42 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact44 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact45 : T2Space TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact46 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact47 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic24 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic31 _ _ _ _ fact42 fact46 fact48 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic54 _ _ _ fact41 fact49 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic139 _ _ _ Shared03.fact107 Shared03.fact91 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h96 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h97 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  propLogic153 _ _ _ fact51 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact54 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact113 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact55 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact56 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic20 _ _ _ fact44 fact55 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact57 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic4 _ _ _ fact44 fact56 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact58 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ fact54 fact57 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact59 : T2Space (sp2) :=
  propLogic79 _ _ _ fact32 fact45 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact60 : BaireSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteCage)))
private theorem fact61 : BaireSpace (sp2) :=
  propLogic79 _ _ _ fact34 fact60 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic115 _ _ _ _ _ _ fact31 fact58 fact59 fact61 fact28 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic82 _ _ _ fact64 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact66 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact67 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic55 _ _ _ fact66 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h126 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h123 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact58 fact67 h126
  exact h123
private theorem fact69 : RegularSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact110 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact70 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact85 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact71 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact72 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact73 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ _ _ fact54 fact72 fact73 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ _ _ fact54 fact69 fact74 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact75 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact77 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic55 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact78 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact79 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact80 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ fact33 fact43 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact82 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact114 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ fact82 fact56 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact84 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic7 _ _ Shared02.fact50 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact85 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic37 _ _ _ Shared02.fact55 fact84 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
private theorem fact86 : ¬(PreconnectedSpace (sp5)) :=
  have _h160 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h161 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic43 _ _ _ fact85 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h166 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h167 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic43 _ _ _ fact87 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h170 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h171 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic43 _ _ _ Shared02.fact63 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic84 _ _ _ Shared00.fact27 Shared02.fact70 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h178 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h179 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact93 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h182 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h183 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h186 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h187 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h190 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h191 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h194 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h195 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact97 : ¬(DiscreteTopology (sp5)) :=
  have _h198 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h201 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h202 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact99 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  have _h205 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h206 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared02.fact54 Shared02.fact73 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact100 : ¬(ContractibleSpace (sp5)) :=
  propLogic47 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic86 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact102 : ¬(CompactSpace (sp5)) :=
  have _h213 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h214 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic43 _ _ _ Shared02.fact50 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact103 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  have _h218 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h219 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic43 _ _ _ Shared02.fact49 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact104 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic24 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact105 : SigmaCompactSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact13 Shared02.fact69 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic58 _ _ _ Shared00.fact36 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact107 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic47 _ _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact108 : T2Space (sp5) :=
  propLogic1 _ _ _ Shared00.fact15 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic114 _ _ _ _ fact108 fact104 fact106 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp5)) (h3 := h3))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic24 _ _ fact109 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact111 : SecondCountableTopology (sp5) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact6 Shared02.fact52 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact113 : BaireSpace (sp5) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp5)))
private theorem fact114 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic115 _ _ _ _ _ _ fact105 fact111 fact108 fact113 fact104 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact115 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic24 _ _ fact110 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h245 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h246 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact117 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h249 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h250 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic89 _ _ _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact118 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h253 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h254 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ _ _ Shared00.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : RegularSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact14 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact120 : T1Space (sp5) :=
  propLogic1 _ _ _ Shared00.fact16 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact121 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic3 _ _ _ _ _ fact105 fact119 fact120 fact99 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact122 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp5)))
private theorem fact123 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact23 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact124 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact4 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact125 : PerfectlyNormalSpace (sp5) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp5)))
private theorem fact126 : CompletelyNormalSpace (sp5) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp5)))
private theorem fact127 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic12 _ _ _ _ fact111 fact126 fact123 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic1 _ _ _ Shared00.fact40 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact129 : ¬(PreconnectedSpace (sp6)) :=
  have _h277 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h278 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h281 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h282 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact131 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact63 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic24 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact133 : T1Space (sp6) :=
  propLogic64 _ _ _ Shared00.fact16 Shared02.fact72 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact134 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact135 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic23 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact136 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact140 : ¬(DiscreteTopology (sp6)) :=
  propLogic47 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact141 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact142 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared02.fact54 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
private theorem fact143 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic64 _ _ _ Shared00.fact17 fact142 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact144 : ¬(ContractibleSpace (sp6)) :=
  propLogic24 _ _ fact130 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact146 : ¬(CompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact50 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact147 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact49 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact148 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic24 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact149 : SigmaCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact13 Shared02.fact69 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact151 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic68 _ _ _ Shared02.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h327 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h328 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact73 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic24 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact154 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact155 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h333 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h334 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact40 Shared02.fact68 Shared00.fact10 Shared02.fact73 fact154 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic24 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact157 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic86 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact158 : SecondCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared00.fact22 Shared02.fact67 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact159 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic47 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h345 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h340 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact158 fact159 h345
  exact h340
private theorem fact161 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact18 Shared02.fact58 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact162 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact19 Shared02.fact60 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact163 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact23 Shared02.fact56 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact164 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact44 Shared02.fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact165 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact6 Shared02.fact52 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact166 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact40 Shared02.fact68 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact167 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact50 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact168 : ¬(PreconnectedSpace (sp3)) :=
  have _h361 : Nonempty (ℕ → Bool) := inferInstance
  have _h362 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic55 _ _ _ fact167 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact51 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact170 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h367 : Nonempty (ℕ → Bool) := inferInstance
  have _h368 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic55 _ _ _ fact169 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact171 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact172 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h373 : Nonempty (ℕ → Bool) := inferInstance
  have _h374 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic55 _ _ _ fact171 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact173 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact174 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact173 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
private theorem fact175 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic101 _ _ _ fact174 Shared02.fact70 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact176 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact175 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact177 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact78 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact178 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ Shared02.fact54 Shared02.fact72 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
private theorem fact179 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic14 _ _ _ fact177 fact178 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact180 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact181 : TotallyDisconnectedSpace (sp3) :=
  propLogic14 _ _ _ fact180 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact182 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact80 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact183 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared02.fact47 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact184 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic26 _ _ _ Shared02.fact55 fact183 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact185 : TotallySeparatedSpace (sp3) :=
  propLogic14 _ _ _ fact182 fact184 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact186 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact187 : ZeroDimensionalSpace (sp3) :=
  propLogic14 _ _ _ fact186 Shared02.fact55 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact189 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h409 : Nonempty (ℕ → Bool) := inferInstance
  have _h410 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic55 _ _ _ fact188 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact190 : ¬(DiscreteTopology (sp3)) :=
  have _h413 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic85 _ _ fact173 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact191 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact69 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact192 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared02.fact73 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact193 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic14 _ _ _ fact191 fact192 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact194 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact195 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact196 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  have _h424 : Nonempty (ℕ → Bool) := inferInstance
  have _h425 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ _ _ fact195 Shared02.fact54 Shared02.fact73 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact197 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic24 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact198 : ¬(ContractibleSpace (sp3)) :=
  propLogic55 _ _ _ fact197 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact199 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic76 _ _ _ _ Shared03.fact59 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic82 _ _ _ fact199 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact201 : ¬(CompactSpace (sp3)) :=
  have _h436 : Nonempty (ℕ → Bool) := inferInstance
  have _h437 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic48 _ _ _ Shared02.fact50 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact202 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h441 : Nonempty (ℕ → Bool) := inferInstance
  have _h442 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic48 _ _ _ Shared02.fact49 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact203 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic24 _ _ fact202 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact204 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact205 : SigmaCompactSpace (sp3) :=
  propLogic14 _ _ _ fact204 Shared02.fact69 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact206 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact208 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact209 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact206 fact208 fact204 fact209 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic54 _ _ _ fact210 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact212 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact213 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact212 fact173 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact214 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic55 _ _ _ fact213 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact215 : T2Space (sp3) :=
  propLogic14 _ _ _ fact206 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact216 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic114 _ _ _ _ fact215 fact203 fact211 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h3 := h3))
private theorem fact217 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact216 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact218 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact219 : SecondCountableTopology (sp3) :=
  propLogic14 _ _ _ fact218 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic14 _ _ _ fact207 Shared02.fact52 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact221 : BaireSpace (sp3) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact222 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic115 _ _ _ _ _ _ fact205 fact219 fact215 fact221 fact203 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact224 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact225 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact226 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact224 fact186 fact218 fact225 fact213 fact173 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h490 : Nonempty (ℕ → Bool) := inferInstance
  have _h491 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic82 _ _ _ fact226 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact228 : T1Space (sp3) :=
  propLogic14 _ _ _ fact225 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h496 : (ZeroDimensionalSpace (sp3)) → (SecondCountableTopology (sp3)) → (T1Space (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp3
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp3) := h1
      let : SecondCountableTopology (sp3) := h2
      let : T1Space (sp3) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)
    have h493 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic75 (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) (T1Space (sp3)) (ZeroDimensionalSpace (sp3)) fact187 fact219 fact228 h496
    exact h493
private theorem fact230 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic75 _ _ _ _ fact187 fact219 fact228 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp3)))
private theorem fact231 : LindelofSpace (sp3) :=
  propLogic117 _ _ _ _ _ fact224 Shared02.fact57 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact232 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic1 _ _ _ fact231 fact187 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (sp3)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp3)))
private theorem fact234 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact235 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic14 _ _ _ fact234 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact236 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact46 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact237 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic14 _ _ _ fact236 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact238 : PerfectlyNormalSpace (sp3) :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact239 : CompletelyNormalSpace (sp3) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact240 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic12 _ _ _ _ fact219 fact239 fact235 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact241 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact242 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic14 _ _ _ fact241 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact243 : ¬(PreconnectedSpace (sp4)) :=
  have _h524 : Nonempty (ℕ → Bool) := inferInstance
  have _h525 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h528 : Nonempty (ℕ → Bool) := inferInstance
  have _h529 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic55 _ _ _ fact171 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact246 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic24 _ _ fact243 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact248 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic79 _ _ _ fact177 fact178 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact249 : TotallyDisconnectedSpace (sp4) :=
  propLogic79 _ _ _ fact180 Shared02.fact73 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact250 : TotallySeparatedSpace (sp4) :=
  propLogic79 _ _ _ fact182 fact184 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact251 : ZeroDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact186 Shared02.fact55 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic55 _ _ _ fact188 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact253 : ¬(DiscreteTopology (sp4)) :=
  propLogic55 _ _ _ fact173 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : TopologyByExample.PunctiformSpace (sp4) :=
  propLogic79 _ _ _ fact191 fact192 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic79 _ _ _ fact195 fact142 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : ¬(ContractibleSpace (sp4)) :=
  propLogic24 _ _ fact244 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact257 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact258 : ¬(CompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact50 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact259 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact49 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact260 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ fact259 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact261 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ fact204 Shared02.fact69 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ fact210 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact263 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic80 _ _ _ Shared02.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ _ _ fact173 Shared02.fact62 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic24 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact266 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ fact218 Shared02.fact67 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact267 : T2Space (sp4) :=
  propLogic79 _ _ _ fact206 Shared02.fact71 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact268 : BaireSpace (sp4) :=
  propLogic79 _ _ _ fact208 Shared02.fact48 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact269 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic115 _ _ _ _ _ _ fact261 fact266 fact267 fact268 fact260 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic24 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact271 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic82 _ _ _ fact226 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : T1Space (sp4) :=
  propLogic79 _ _ _ fact225 Shared02.fact72 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h588 : (ZeroDimensionalSpace (sp4)) → (SecondCountableTopology (sp4)) → (T1Space (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp4
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp4) := h1
      let : SecondCountableTopology (sp4) := h2
      let : T1Space (sp4) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h585 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic75 (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) (T1Space (sp4)) (ZeroDimensionalSpace (sp4)) fact251 fact266 fact272 h588
    exact h585
private theorem fact274 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic75 _ _ _ _ Shared02.fact55 Shared02.fact67 Shared02.fact72 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
private theorem fact275 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic79 _ _ _ fact194 fact274 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact277 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic79 _ _ _ fact276 Shared02.fact58 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact279 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact278 Shared02.fact60 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact234 Shared02.fact56 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact281 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h606 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h605 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact281 h606
    exact h605
private theorem fact283 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact218 fact282 fact234 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact284 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact283 Shared02.fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact285 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ fact207 Shared02.fact52 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ fact241 Shared02.fact68 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared02.fact51 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact288 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic129 _ _ _ _ fact287 Shared02.fact47 Shared02.fact50 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact289 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic7 _ _ Shared02.fact50 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic156 _ _ _ _ fact288 Shared02.fact47 fact289 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact291 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic24 _ _ fact87 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact293 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact294 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic24 _ _ fact293 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic24 _ _ fact294 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h630 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h629 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic75 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) Shared02.fact55 Shared02.fact67 Shared02.fact72 h630
    exact h629
private theorem fact297 : ¬(PreconnectedSpace (sp1)) :=
  have _h632 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h633 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact298 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h636 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h637 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact299 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact300 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact301 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact302 : LocallyConnectedSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact62 fact301 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact297 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact304 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ Shared01.fact57 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact305 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact306 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact307 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact73 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact308 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact77 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact74 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact311 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ Shared01.fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact312 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact69 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact313 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact298 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact314 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact315 : ¬(CompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact316 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact317 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact316 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact318 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact317 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact319 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact320 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact319 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact68 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact322 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact323 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic57 _ _ fact322 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact324 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic58 _ _ _ Shared01.fact58 fact323 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h684 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h685 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic73 _ _ _ Shared01.fact61 fact322 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact327 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact328 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact329 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ Shared01.fact75 fact328 Shared01.fact61 fact322 Shared01.fact51 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact330 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact331 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact332 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ Shared01.fact59 fact327 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact333 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ Shared01.fact56 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h702 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h697 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact332 fact333 h702
  exact h697
private theorem fact335 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact54 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact336 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared01.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact338 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact52 fact337 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact340 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact341 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact342 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact343 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic12 _ _ _ _ fact327 fact342 fact337 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact344 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact78 fact343 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact45 fact339 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact346 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact75 fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact347 : ¬(PreconnectedSpace (sp0)) :=
  have h725 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  let : Nonempty TopologyByExample.DisjointCubes := h725
  have _h724 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  have _h726 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h730 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  let : Nonempty TopologyByExample.DisjointCubes := h730
  have _h729 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  have _h731 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact349 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact62 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact350 : LocallyConnectedSpace (sp0) :=
  propLogic64 _ _ _ fact349 fact301 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact351 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact347 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact352 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact353 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic43 _ _ _ fact352 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact354 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact353 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact355 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic24 _ _ fact316 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic11 _ _ _ fact300 fact355 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact357 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic43 _ _ _ fact356 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact358 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact359 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic43 _ _ _ fact358 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact360 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact358 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact361 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic43 _ _ _ fact360 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact362 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact363 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact364 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact363 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact365 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic24 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact366 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact367 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic22 _ _ _ fact364 fact366 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic43 _ _ _ fact367 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic23 _ _ _ fact327 fact319 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact370 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic43 _ _ _ fact369 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact371 : ¬(DiscreteTopology (sp0)) :=
  propLogic43 _ _ _ fact355 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact372 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic24 _ _ fact356 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact373 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic43 _ _ _ fact372 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact374 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact348 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact375 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact376 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ _ fact365 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact377 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ fact316 («conditional_rule.sum-weakly-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact378 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact377 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact379 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic43 _ _ _ fact319 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact380 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared01.fact68 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact380 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact382 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact383 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic138 _ _ _ fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact384 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ _ _ fact382 fact355 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact385 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact384 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact386 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact75 Shared03.fact73 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact387 : RegularSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact70 Shared03.fact70 («conditional_rule.sum-regular» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact388 : WeaklyLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact65 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact389 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact387 fact388 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))))
private theorem fact390 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared01.fact75 Shared03.fact73 Shared01.fact58 Shared03.fact44 Shared01.fact51 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact391 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ fact386 fact328 fact389 fact322 fact390 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact385 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact393 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact394 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ fact393 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact395 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact59 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact396 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ fact395 fact327 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact397 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact398 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic43 _ _ _ fact397 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h826 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h819 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact396 fact398 h826
  exact h819
private theorem fact400 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared01.fact54 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact401 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ fact400 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact402 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared01.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact403 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact402 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact404 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact52 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact405 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact404 fact337 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact406 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact78 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact407 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact406 fact343 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared01.fact45 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ fact408 fact339 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact410 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ fact386 fact328 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact26, fact28, fact31, fact37, fact50, fact52, fact53, fact62, fact63, fact65, fact68, fact67, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_false fact28) (dec_true fact31) (dec_false fact37) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_false fact62) (dec_false fact63) (dec_false fact65) (dec_false fact68) (dec_false fact67) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact81, fact83⟩, realises12⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact86, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact104, fact105, fact106, fact107, fact109, fact110, fact114, fact115, fact116, fact117, fact118, fact121, fact122, fact123, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_true fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact112, fact128⟩, realises38⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact129, fact130, fact131, fact132, fact135, fact134, fact136, fact137, fact138, fact139, fact140, fact141, fact143, fact144, fact145, fact146, fact148, fact149, fact150, fact151, fact152, fact153, fact155, fact156, fact157, fact160, fact159, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact159) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact165, fact166⟩, realises39⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact168, fact170, fact172, fact175, fact176, fact179, fact181, fact185, fact187, fact189, fact190, fact193, fact196, fact198, fact200, fact201, fact203, fact205, fact211, fact214, fact216, fact217, fact222, fact223, fact227, fact229, fact230, fact232, fact233, fact235, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact175) (dec_false fact176) (dec_true fact179) (dec_true fact181) (dec_true fact185) (dec_true fact187) (dec_false fact189) (dec_false fact190) (dec_true fact193) (dec_true fact196) (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact203) (dec_true fact205) (dec_false fact211) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact222) (dec_false fact223) (dec_false fact227) (dec_true fact229) (dec_true fact230) (dec_true fact232) (dec_true fact233) (dec_true fact235) (dec_true fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact220, fact242⟩, realises52⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact263, fact264, fact265, fact269, fact270, fact271, fact273, fact275, fact277, fact279, fact280, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact273) (dec_true fact275) (dec_true fact277) (dec_true fact279) (dec_true fact280) (dec_true fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact285, fact286⟩, realises53⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨fact85, fact87, Shared02.fact63, fact290, fact288, fact178, Shared02.fact73, fact184, Shared02.fact55, Shared02.fact47, Shared02.fact59, fact192, fact142, fact291, fact292, Shared02.fact50, Shared02.fact44, Shared02.fact69, Shared02.fact64, Shared02.fact62, fact293, fact294, fact154, fact295, Shared02.fact66, fact296, fact274, Shared02.fact58, Shared02.fact60, Shared02.fact56, Shared02.fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false fact85) (dec_false fact87) (dec_false Shared02.fact63) (dec_false fact290) (dec_false fact288) (dec_true fact178) (dec_true Shared02.fact73) (dec_true fact184) (dec_true Shared02.fact55) (dec_true Shared02.fact47) (dec_false Shared02.fact59) (dec_true fact192) (dec_true fact142) (dec_false fact291) (dec_false fact292) (dec_false Shared02.fact50) (dec_false Shared02.fact44) (dec_true Shared02.fact69) (dec_false Shared02.fact64) (dec_true Shared02.fact62) (dec_false fact293) (dec_false fact294) (dec_false fact154) (dec_false fact295) (dec_false Shared02.fact66) (dec_true fact296) (dec_true fact274) (dec_true Shared02.fact58) (dec_true Shared02.fact60) (dec_true Shared02.fact56) (dec_true Shared02.fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared02.fact52, Shared02.fact68⟩, realises58⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact297, fact298, fact302, fact303, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact304, fact313, fact314, fact315, fact318, fact320, fact321, fact324, fact325, fact326, fact329, fact330, fact331, fact334, fact333, fact335, fact336, fact338, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact297) (dec_false fact298) (dec_true fact302) (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact304) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact318) (dec_false fact320) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact334) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_true fact338) (dec_true fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact345, fact346⟩, realises62⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact347, fact348, fact350, fact351, fact354, fact357, fact359, fact361, fact368, fact370, fact371, fact373, fact353, fact374, fact375, fact376, fact378, fact379, fact381, fact383, fact384, fact385, fact391, fact392, fact394, fact399, fact398, fact401, fact403, fact405, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact347) (dec_false fact348) (dec_true fact350) (dec_false fact351) (dec_false fact354) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact373) (dec_false fact353) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact391) (dec_false fact392) (dec_false fact394) (dec_false fact399) (dec_false fact398) (dec_false fact401) (dec_false fact403) (dec_true fact405) (dec_true fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact409, fact410⟩, realises65⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
