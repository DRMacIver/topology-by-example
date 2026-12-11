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
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic68 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic65 _ _ _ Shared03.fact420 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact447 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact457 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact461 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact467 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact450 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp4)) :=
  propLogic65 _ _ _ Shared03.fact415 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact448 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp4)) :=
  propLogic68 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic68 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp4) :=
  propLogic80 _ _ _ Shared03.fact384 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared01.fact285 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic17 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic76 _ _ _ Shared03.fact424 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h64 : Nonempty (ℕ → unitInterval) := condition0
  have _h65 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic215 _ _ _ Shared03.fact437 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact37 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic3 _ _ _ fact28 fact37 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic4 _ _ _ fact28 fact38 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact40 : SecondCountableTopology (sp4) :=
  propLogic80 _ _ _ Shared03.fact389 fact39 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : T2Space (sp4) :=
  propLogic80 _ _ _ Shared03.fact396 fact29 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact42 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ _ _ fact24 fact40 fact41 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact43 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic78 _ _ _ Shared01.fact300 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact45 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic65 _ _ _ Shared03.fact417 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h88 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h85 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact40 fact45 h88
  exact h85
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact411 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact410 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact406 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact405 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic80 _ _ _ Shared03.fact381 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic80 _ _ _ Shared03.fact453 fact38 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty TopologyByExample.InfiniteBroom := by
  have h102 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty TopologyByExample.PolCompactum := by
  have h104 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h104
private theorem fact55 : ¬(PreconnectedSpace (sp3)) :=
  have _h103 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h105 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h108 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h109 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact57 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact58 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic100 _ _ _ fact57 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact59 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic98 _ _ _ Shared01.fact177 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact61 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact63 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic100 _ _ _ fact62 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact64 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact65 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic100 _ _ _ fact64 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact67 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic100 _ _ _ fact66 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact68 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact69 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact70 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact71 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic19 _ _ _ fact68 fact70 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic100 _ _ _ fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact73 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact74 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic51 _ _ _ fact74 fact71 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact76 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic100 _ _ _ fact75 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact77 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact78 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact79 : ¬(DiscreteTopology (sp3)) :=
  propLogic100 _ _ _ fact78 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact80 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact81 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic100 _ _ _ fact80 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact82 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact83 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact84 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact85 : ¬(CompactSpace (sp3)) :=
  propLogic100 _ _ _ fact84 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact87 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic100 _ _ _ fact86 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact89 : SigmaCompactSpace (sp3) :=
  propLogic99 _ _ _ fact88 Shared01.fact174 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact90 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact91 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact93 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h170 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact94 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic90 _ _ _ _ _ fact90 fact91 fact88 fact93 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact95 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic100 _ _ _ fact94 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact96 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic101 _ _ _ Shared01.fact178 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h177 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h178 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic183 _ _ _ _ _ fact86 Shared01.fact179 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact99 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact100 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic3 _ _ _ fact74 fact99 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact101 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ _ fact74 fact100 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact102 : SecondCountableTopology (sp3) :=
  propLogic99 _ _ _ fact101 Shared01.fact170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact103 : T2Space (sp3) :=
  propLogic99 _ _ _ fact90 Shared01.fact175 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic93 _ _ _ _ _ fact89 fact102 fact103 fact87 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic100 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h201 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h198 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact102 fact109 h201
  exact h198
private theorem fact111 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact173 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact112 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact172 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact113 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic98 _ _ _ Shared01.fact168 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact114 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact115 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact116 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact117 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact118 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact119 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic59 _ _ _ _ _ fact88 fact116 fact117 fact118 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact120 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact121 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic5 _ _ _ _ fact120 fact101 fact116 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact122 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic12 _ _ _ _ fact101 fact115 fact121 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact123 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic99 _ _ _ fact122 Shared01.fact180 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact124 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic99 _ _ _ fact73 Shared01.fact166 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact125 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic99 _ _ _ fact100 Shared01.fact169 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty TopologyByExample.DisjointCubes := by
  have h231 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h233 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h233
private theorem fact128 : ¬(PreconnectedSpace (sp1)) :=
  have _h232 : Nonempty TopologyByExample.DisjointCubes := condition126
  have _h234 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact129 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h237 : Nonempty TopologyByExample.DisjointCubes := condition126
  have _h238 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact130 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact131 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact132 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact133 : LocallyConnectedSpace (sp1) :=
  propLogic99 _ _ _ Shared02.fact303 fact132 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact134 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact135 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic100 _ _ _ Shared01.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact159 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact138 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact156 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact139 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact160 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact162 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact141 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact157 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact142 : ¬(DiscreteTopology (sp1)) :=
  propLogic100 _ _ _ Shared01.fact138 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact143 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact153 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact144 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact146 : ¬(CompactSpace (sp1)) :=
  propLogic100 _ _ _ Shared01.fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact147 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact148 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact149 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact148 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact150 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact151 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact150 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic100 _ _ _ Shared02.fact313 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact153 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic87 _ _ fact153 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic111 _ _ _ Shared02.fact284 fact154 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h285 : Nonempty TopologyByExample.DisjointCubes := condition126
  have _h286 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic134 _ _ _ _ _ Shared02.fact298 fact148 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact158 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact159 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ Shared02.fact280 fact159 Shared02.fact298 fact153 Shared02.fact285 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic114 _ _ _ Shared01.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact163 : SecondCountableTopology (sp1) :=
  propLogic99 _ _ _ Shared02.fact279 fact158 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic100 _ _ _ Shared01.fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h303 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h298 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact163 fact164 h303
  exact h298
private theorem fact166 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic100 _ _ _ Shared02.fact291 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact167 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic100 _ _ _ Shared02.fact290 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact168 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact169 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared02.fact287 fact168 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact170 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact171 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact172 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact173 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic12 _ _ _ _ fact158 fact173 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared02.fact320 fact174 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic99 _ _ _ Shared02.fact275 fact170 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic99 _ _ _ Shared02.fact280 fact159 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h326 : Nonempty TopologyByExample.DisjointCubes := condition126
  let : Nonempty TopologyByExample.DisjointCubes := h326
  have h325 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h325
private theorem fact179 : ¬(PreconnectedSpace (sp0)) :=
  have _h327 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition178
  have _h328 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact180 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h331 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition178
  have _h332 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact181 : LocallyConnectedSpace (sp0) :=
  propLogic99 _ _ _ Shared02.fact305 fact132 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact182 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact183 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic98 _ _ _ fact183 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact186 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic11 _ _ _ fact131 fact186 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact188 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic98 _ _ _ fact187 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact189 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact190 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic98 _ _ _ fact189 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact191 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact192 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic98 _ _ _ fact191 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact193 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact194 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact195 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact196 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact197 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic7 _ _ fact196 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact198 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic19 _ _ _ fact195 fact197 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic98 _ _ _ fact198 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic16 _ _ _ fact158 fact150 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact201 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic98 _ _ _ fact200 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact202 : ¬(DiscreteTopology (sp0)) :=
  propLogic98 _ _ _ fact186 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact203 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact204 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic98 _ _ _ fact203 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact205 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact206 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact207 : ¬(CompactSpace (sp0)) :=
  propLogic98 _ _ _ fact196 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact208 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact148 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact209 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact150 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic100 _ _ _ Shared02.fact314 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact211 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic164 _ _ _ Shared02.fact297 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h393 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition178
  have _h394 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition127
  propLogic134 _ _ _ _ _ Shared02.fact302 fact148 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ Shared02.fact316 fact159 Shared02.fact302 fact153 Shared02.fact286 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact217 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic116 _ _ _ fact216 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact218 : SecondCountableTopology (sp0) :=
  propLogic99 _ _ _ Shared02.fact315 fact158 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact219 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic98 _ _ _ fact219 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h409 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h404 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact218 fact220 h409
  exact h404
private theorem fact222 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic100 _ _ _ Shared02.fact292 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact223 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic100 _ _ _ Shared02.fact293 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic99 _ _ _ Shared02.fact289 fact168 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic99 _ _ _ Shared02.fact324 fact174 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic99 _ _ _ Shared02.fact278 fact170 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact227 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic99 _ _ _ Shared02.fact316 fact159 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition228 : Nonempty ℝ := by
  have h424 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty (ℝ × ℝ) := by
  have h425 : Nonempty ℝ := condition228
  let : Nonempty ℝ := h425
  have h426 : Nonempty ℝ := condition228
  let : Nonempty ℝ := h426
  have h423 : Nonempty (ℝ × ℝ) := inferInstance
  exact h423
private theorem fact230 : ¬(PreconnectedSpace (sp5)) :=
  have _h427 : Nonempty (ℝ × ℝ) := condition229
  have _h428 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact231 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h431 : Nonempty (ℝ × ℝ) := condition229
  have _h432 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact232 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic68 _ _ _ fact57 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact233 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact234 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic65 _ _ _ Shared02.fact352 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact235 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic68 _ _ _ fact62 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact237 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic68 _ _ _ fact64 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact238 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic68 _ _ _ fact66 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic68 _ _ _ fact71 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact240 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic68 _ _ _ fact75 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact241 : ¬(DiscreteTopology (sp5)) :=
  propLogic68 _ _ _ fact78 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact242 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic68 _ _ _ fact80 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact243 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact244 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact245 : ¬(CompactSpace (sp5)) :=
  propLogic68 _ _ _ fact84 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact246 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic68 _ _ _ fact86 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact247 : SigmaCompactSpace (sp5) :=
  propLogic80 _ _ _ Shared00.fact260 fact88 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact248 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic68 _ _ _ fact94 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact249 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic17 _ _ _ _ fact68 fact117 fact93 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact250 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic76 _ _ _ Shared00.fact238 fact249 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact251 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h473 : Nonempty (ℝ × ℝ) := condition229
  have _h474 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic215 _ _ _ Shared00.fact244 fact57 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact252 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact251 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact253 : SecondCountableTopology (sp5) :=
  propLogic80 _ _ _ Shared02.fact363 fact101 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact254 : T2Space (ℝ × ℝ) :=
  propLogic50 _ _ Shared03.fact155 Shared03.fact155 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact255 : T2Space (sp5) :=
  propLogic80 _ _ _ fact254 fact90 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact256 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ _ _ fact247 fact253 fact255 fact246 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact258 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic62 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact259 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic68 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h493 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h490 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact253 fact259 h493
  exact h490
private theorem fact261 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic65 _ _ _ Shared02.fact340 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact346 fact120 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact337 fact121 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact378 fact122 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact327 fact73 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact266 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact365 fact100 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact267 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact268 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact269 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact270 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact271 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact273 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact274 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact275 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact276 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic11 _ _ _ fact270 fact276 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact278 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact280 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact281 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact282 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact283 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic10 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact284 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact285 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic9 _ _ _ fact280 fact284 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact286 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact288 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact289 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic169 _ _ _ _ fact286 fact288 fact278 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact290 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact291 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact292 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact293 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact294 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ _ fact281 fact293 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact295 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic1 _ _ _ fact287 fact293 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact296 : BaireSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact297 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.HyperbolicRegion := by
  have h548 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h548
private theorem fact299 : ¬(Subsingleton TopologyByExample.HyperbolicRegion) :=
  have _h549 : Nonempty TopologyByExample.HyperbolicRegion := condition298
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  propLogic90 _ _ _ _ _ fact288 fact296 fact294 fact299 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact303 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact304 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact305 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h557 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h556 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact280 fact305 h557
  exact h556
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact308 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact309 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic5 _ _ _ _ fact307 fact280 fact308 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact310 : PerfectlyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact311 : CompletelyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact312 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic12 _ _ _ _ fact280 fact311 fact309 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact313 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition314 : Nonempty (ℕ → Bool) := by
  have h572 : Nonempty (ℕ → Bool) := inferInstance
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition315 : Nonempty TopologyByExample.CombSpace := by
  have h574 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h573 : Nonempty (ℕ → Bool) := condition314
  let : Nonempty (ℕ → Bool) := h573
  have h575 : Nonempty TopologyByExample.CombSpace := condition315
  let : Nonempty TopologyByExample.CombSpace := h575
  have h571 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h571
private theorem fact317 : ¬(PreconnectedSpace (sp2)) :=
  have _h576 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition316
  have _h577 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact318 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h580 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition316
  have _h581 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact319 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic98 _ _ _ fact57 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact321 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic100 _ _ _ Shared00.fact339 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact322 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic98 _ _ _ fact62 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact324 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic98 _ _ _ fact64 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact325 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic98 _ _ _ fact66 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic98 _ _ _ fact71 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact327 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic98 _ _ _ fact75 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact328 : ¬(DiscreteTopology (sp2)) :=
  propLogic98 _ _ _ fact78 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact329 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic98 _ _ _ fact80 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact330 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact331 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact317 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact332 : ¬(CompactSpace (sp2)) :=
  propLogic98 _ _ _ fact84 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact333 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact86 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact334 : SigmaCompactSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact360 fact88 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact335 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic98 _ _ _ fact94 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact336 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic111 _ _ _ Shared00.fact340 fact249 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact337 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h620 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition316
  have _h621 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic134 _ _ _ _ _ Shared00.fact348 fact86 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact338 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact339 : SecondCountableTopology (sp2) :=
  propLogic99 _ _ _ Shared00.fact356 fact101 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact340 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic55 _ _ _ Shared01.fact107 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact341 : T2Space (sp2) :=
  propLogic99 _ _ _ fact340 fact90 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact342 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ _ _ fact334 fact339 fact341 fact333 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact343 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact344 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic116 _ _ _ fact106 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact345 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic98 _ _ _ fact108 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h640 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h637 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact339 fact345 h640
  exact h637
private theorem fact347 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact321 fact119 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact348 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact327 fact120 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact349 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact318 fact121 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact350 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact369 fact122 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact282 fact73 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact352 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic99 _ _ _ Shared00.fact358 fact100 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact353 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic7 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact354 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic14 _ _ _ Shared03.fact98 fact353 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition355 : Nonempty Circle := by
  have h658 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition356 : Nonempty TopologyByExample.MetricFan := by
  have h660 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h660
private theorem fact357 : ¬(PreconnectedSpace (sp8)) :=
  have _h659 : Nonempty Circle := condition355
  have _h661 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic98 _ _ _ fact354 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h666 : Nonempty Circle := condition355
  have _h667 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic98 _ _ _ fact358 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(LocallyConnectedSpace (sp8)) :=
  have _h670 : Nonempty Circle := condition355
  have _h671 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic98 _ _ _ Shared03.fact107 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact28 Shared03.fact114 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact361 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h678 : Nonempty Circle := condition355
  have _h679 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic100 _ _ _ Shared03.fact361 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h682 : Nonempty Circle := condition355
  have _h683 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic100 _ _ _ Shared03.fact357 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h686 : Nonempty Circle := condition355
  have _h687 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic100 _ _ _ Shared03.fact363 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h690 : Nonempty Circle := condition355
  have _h691 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic100 _ _ _ Shared03.fact372 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h694 : Nonempty Circle := condition355
  have _h695 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic100 _ _ _ Shared00.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(DiscreteTopology (sp8)) :=
  have _h698 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic61 _ _ Shared03.fact339 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h701 : Nonempty Circle := condition355
  have _h702 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic114 _ _ _ Shared03.fact346 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  have _h705 : Nonempty Circle := condition355
  have _h706 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact332 Shared03.fact97 Shared03.fact117 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(ContractibleSpace (sp8)) :=
  propLogic100 _ _ _ Shared00.fact14 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic114 _ _ _ Shared00.fact29 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : ¬(CompactSpace (sp8)) :=
  have _h713 : Nonempty Circle := condition355
  have _h714 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic98 _ _ _ Shared03.fact92 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact374 : ¬(LocallyCompactSpace (sp8)) :=
  have _h717 : Nonempty Circle := condition355
  have _h718 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic116 _ _ _ Shared03.fact88 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : SigmaCompactSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact352 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic111 _ _ _ Shared00.fact37 Shared03.fact108 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic100 _ _ _ Shared03.fact340 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : ¬(WeaklyLocallyCompactSpace (sp8)) :=
  have _h728 : Nonempty Circle := condition355
  have _h729 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic98 _ _ _ Shared03.fact91 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic117 _ _ _ fact378 fact376 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h2 := h2))
private theorem fact380 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact379 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact381 : SecondCountableTopology (sp8) :=
  propLogic1 _ _ _ Shared03.fact319 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : T2Space (sp8) :=
  propLogic1 _ _ _ Shared03.fact354 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic93 _ _ _ _ _ fact375 fact381 fact382 fact374 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact384 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact385 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h743 : Nonempty Circle := condition355
  have _h744 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic114 _ _ _ Shared00.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h747 : Nonempty Circle := condition355
  have _h748 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic119 _ _ _ _ _ Shared03.fact307 Shared03.fact338 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact387 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h751 : Nonempty Circle := condition355
  have _h752 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic114 _ _ _ Shared03.fact328 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact388 : RegularSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact320 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : T1Space (sp8) :=
  propLogic1 _ _ _ Shared03.fact355 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic59 _ _ _ _ _ fact375 fact388 fact389 fact370 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp8)))
private theorem fact391 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp8)))
private theorem fact392 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact321 Shared03.fact99 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact393 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact309 Shared03.fact94 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact394 : PerfectlyNormalSpace (sp8) :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact395 : CompletelyNormalSpace (sp8) :=
  propLogic2 _ _ fact394 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp8)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic12 _ _ _ _ fact381 fact395 fact392 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp8)))
private theorem fact397 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact311 Shared03.fact95 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact398 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic1 _ _ _ Shared03.fact318 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact399 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic91 _ _ _ fact90 fact62 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact400 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic7 _ _ fact399 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact401 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact402 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact403 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact404 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic93 _ _ _ _ _ fact88 fact101 fact90 fact86 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact405 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h789 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h788 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic51 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact68 fact57 h789
  exact h788
private theorem fact407 : ¬(PreconnectedSpace (sp6)) :=
  have _h791 : Nonempty (ℕ → Bool) := condition314
  have _h792 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic65 _ _ _ Shared01.fact73 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact408 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h795 : Nonempty (ℕ → Bool) := condition314
  have _h796 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic65 _ _ _ Shared01.fact75 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact409 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic137 _ _ _ Shared01.fact120 Shared03.fact114 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact410 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact411 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared03.fact93 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact412 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic21 _ _ _ Shared03.fact98 fact411 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact413 : TotallySeparatedSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact126 fact412 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact414 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared03.fact117 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact415 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact114 fact414 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact416 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h813 : Nonempty (ℕ → Bool) := condition314
  have _h814 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact333 Shared03.fact97 Shared03.fact117 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact417 : ¬(ContractibleSpace (sp6)) :=
  propLogic65 _ _ _ Shared01.fact76 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic78 _ _ _ Shared01.fact99 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact419 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h822 : Nonempty (ℕ → Bool) := condition314
  have _h823 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic68 _ _ _ Shared03.fact91 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact420 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic117 _ _ _ fact419 Shared01.fact216 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact421 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact422 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact421 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact423 : T1Space (sp6) :=
  propLogic55 _ _ _ Shared03.fact289 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h833 : (ZeroDimensionalSpace (sp6)) → (SecondCountableTopology (sp6)) → (T1Space (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp6
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp6) := h1
      let : SecondCountableTopology (sp6) := h2
      let : T1Space (sp6) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)
    have h830 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic85 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) (T1Space (sp6)) (ZeroDimensionalSpace (sp6)) Shared01.fact209 Shared01.fact198 fact423 h833
    exact h830
private theorem fact425 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic85 _ _ _ _ Shared01.fact209 Shared01.fact198 fact423 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp6)))
private theorem fact426 : ¬(PreconnectedSpace (sp7)) :=
  have _h837 : Nonempty (ℕ → Bool) := condition314
  have _h838 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h841 : Nonempty (ℕ → Bool) := condition314
  have _h842 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact301 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact429 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact430 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact429 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact431 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic80 _ _ _ Shared01.fact123 Shared03.fact118 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : TotallyDisconnectedSpace (sp7) :=
  propLogic80 _ _ _ Shared01.fact121 Shared03.fact117 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : TotallySeparatedSpace (sp7) :=
  propLogic80 _ _ _ Shared01.fact126 fact412 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact434 : ZeroDimensionalSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact287 Shared03.fact98 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact435 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact348 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : ¬(DiscreteTopology (sp7)) :=
  propLogic65 _ _ _ Shared03.fact291 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : TopologyByExample.PunctiformSpace (sp7) :=
  propLogic80 _ _ _ Shared01.fact114 fact414 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic80 _ _ _ Shared03.fact333 Shared03.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact439 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact427 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact440 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact426 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact441 : ¬(CompactSpace (sp7)) :=
  propLogic68 _ _ _ Shared03.fact92 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact442 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic68 _ _ _ Shared03.fact88 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : SigmaCompactSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact305 Shared03.fact113 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact444 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic65 _ _ _ Shared01.fact109 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic97 _ _ _ Shared03.fact106 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h881 : Nonempty (ℕ → Bool) := condition314
  have _h882 : Nonempty TopologyByExample.MetricFan := condition356
  propLogic229 _ _ _ _ _ Shared03.fact299 Shared03.fact88 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact447 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact446 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact448 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic192 _ _ _ _ _ _ _ Shared03.fact288 Shared03.fact111 Shared03.fact93 Shared03.fact102 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact449 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact447 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact450 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic78 _ _ _ Shared01.fact115 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact451 : SecondCountableTopology (sp7) :=
  propLogic80 _ _ _ Shared03.fact288 Shared03.fact111 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact452 : T1Space (sp7) :=
  propLogic80 _ _ _ Shared03.fact289 Shared03.fact116 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h897 : (ZeroDimensionalSpace (sp7)) → (SecondCountableTopology (sp7)) → (T1Space (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp7
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp7) := h1
      let : SecondCountableTopology (sp7) := h2
      let : T1Space (sp7) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)
    have h892 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic85 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) (T1Space (sp7)) (ZeroDimensionalSpace (sp7)) fact434 fact451 fact452 h897
    exact h892
private theorem fact454 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic85 _ _ _ _ Shared03.fact98 Shared03.fact111 Shared03.fact116 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
private theorem fact455 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic80 _ _ _ Shared03.fact322 fact454 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact325 Shared03.fact101 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact457 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact330 Shared03.fact103 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact458 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact323 Shared03.fact99 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact459 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact370 Shared03.fact119 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact460 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact285 Shared03.fact95 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact461 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact303 Shared03.fact112 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact462 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ Shared03.fact94 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic46 _ _ _ _ fact462 Shared03.fact93 Shared03.fact92 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact464 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic7 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact465 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic230 _ _ _ _ fact463 Shared03.fact93 fact464 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact466 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact467 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact468 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact469 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact470 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact471 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact469 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h931 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h930 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic85 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) Shared03.fact98 Shared03.fact111 Shared03.fact116 h931
    exact h930
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact42, fact43, fact44, fact46, fact45, fact47, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact51, fact52⟩, realises9⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact55, fact56, fact58, fact59, fact61, fact63, fact65, fact67, fact72, fact76, fact79, fact81, fact60, fact82, fact83, fact85, fact87, fact89, fact95, fact96, fact97, fact98, fact104, fact105, fact107, fact110, fact109, fact111, fact112, fact113, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact72) (dec_false fact76) (dec_false fact79) (dec_false fact81) (dec_false fact60) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_true fact89) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact110) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact124, fact125⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact128, fact129, fact133, fact134, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact135, fact144, fact145, fact146, fact149, fact151, fact152, fact155, fact156, fact157, fact160, fact161, fact162, fact165, fact164, fact166, fact167, fact169, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact128) (dec_false fact129) (dec_true fact133) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact135) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_true fact169) (dec_true fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact176, fact177⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact179, fact180, fact181, fact182, fact185, fact188, fact190, fact192, fact199, fact201, fact202, fact204, fact184, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact217, fact221, fact220, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact185) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact199) (dec_false fact201) (dec_false fact202) (dec_false fact204) (dec_false fact184) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact217) (dec_false fact221) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact226, fact227⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact230, fact231, fact232, fact233, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact234, fact243, fact244, fact245, fact246, fact247, fact248, fact250, fact251, fact252, fact256, fact257, fact258, fact260, fact259, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact234) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_false fact259) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact265, fact266⟩, realises71⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact267, fact268, fact271, fact272, fact274, fact277, fact278, fact279, fact283, fact285, fact276, fact289, fact273, fact290, fact291, fact292, fact286, fact294, fact300, fact297, fact301, fact302, fact275, fact303, fact304, fact306, fact305, fact282, fact307, fact309, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact267) (dec_false fact268) (dec_true fact271) (dec_false fact272) (dec_false fact274) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact283) (dec_false fact285) (dec_false fact276) (dec_false fact289) (dec_false fact273) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact286) (dec_true fact294) (dec_false fact300) (dec_false fact297) (dec_false fact301) (dec_false fact302) (dec_false fact275) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact305) (dec_false fact282) (dec_true fact307) (dec_true fact309) (dec_true fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact295, fact313⟩, realises75⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact317, fact318, fact319, fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact321, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact342, fact343, fact344, fact346, fact345, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact321) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact346) (dec_false fact345) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_true fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact351, fact352⟩, realises106⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact379, fact380, fact383, fact384, fact385, fact386, fact387, fact390, fact391, fact392, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact390) (dec_true fact391) (dec_true fact392) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact397, fact398⟩, realises108⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact68, fact69, fact57, fact399, fact400, fact62, fact64, fact66, fact71, fact75, fact78, fact80, fact118, fact401, fact92, fact84, fact86, fact88, fact94, fact249, fact402, fact403, fact404, fact405, fact106, fact406, fact108, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact68) (dec_false fact69) (dec_false fact57) (dec_false fact399) (dec_false fact400) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact71) (dec_false fact75) (dec_false fact78) (dec_false fact80) (dec_true fact118) (dec_false fact401) (dec_false fact92) (dec_false fact84) (dec_false fact86) (dec_true fact88) (dec_false fact94) (dec_false fact249) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact106) (dec_false fact406) (dec_false fact108) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact73, fact100⟩, realises109⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact407, fact408, Shared01.fact214, fact409, fact410, Shared01.fact225, Shared01.fact223, fact413, Shared01.fact209, Shared01.fact218, Shared01.fact211, fact415, fact416, fact417, fact418, Shared01.fact184, Shared01.fact202, Shared01.fact195, Shared01.fact216, Shared01.fact213, fact420, fact421, Shared01.fact203, fact422, Shared01.fact217, fact424, fact425, Shared01.fact210, Shared01.fact212, Shared01.fact206, Shared01.fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact407) (dec_false fact408) (dec_false Shared01.fact214) (dec_false fact409) (dec_false fact410) (dec_true Shared01.fact225) (dec_true Shared01.fact223) (dec_true fact413) (dec_true Shared01.fact209) (dec_false Shared01.fact218) (dec_false Shared01.fact211) (dec_true fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false Shared01.fact184) (dec_false Shared01.fact202) (dec_true Shared01.fact195) (dec_false Shared01.fact216) (dec_false Shared01.fact213) (dec_false fact420) (dec_false fact421) (dec_false Shared01.fact203) (dec_false fact422) (dec_false Shared01.fact217) (dec_true fact424) (dec_true fact425) (dec_true Shared01.fact210) (dec_true Shared01.fact212) (dec_true Shared01.fact206) (dec_true Shared01.fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared01.fact189, Shared01.fact220⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact453, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact453) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_true fact458) (dec_true fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact460, fact461⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨fact354, fact358, Shared03.fact107, fact465, fact463, Shared03.fact118, Shared03.fact117, fact412, Shared03.fact98, Shared03.fact93, Shared03.fact102, fact414, Shared03.fact105, fact466, fact467, Shared03.fact92, Shared03.fact88, Shared03.fact113, Shared03.fact108, Shared03.fact106, fact468, fact469, fact470, fact471, Shared03.fact110, fact472, fact454, Shared03.fact101, Shared03.fact103, Shared03.fact99, Shared03.fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false fact354) (dec_false fact358) (dec_false Shared03.fact107) (dec_false fact465) (dec_false fact463) (dec_true Shared03.fact118) (dec_true Shared03.fact117) (dec_true fact412) (dec_true Shared03.fact98) (dec_true Shared03.fact93) (dec_false Shared03.fact102) (dec_true fact414) (dec_true Shared03.fact105) (dec_false fact466) (dec_false fact467) (dec_false Shared03.fact92) (dec_false Shared03.fact88) (dec_true Shared03.fact113) (dec_false Shared03.fact108) (dec_true Shared03.fact106) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false Shared03.fact110) (dec_true fact472) (dec_true fact454) (dec_true Shared03.fact101) (dec_true Shared03.fact103) (dec_true Shared03.fact99) (dec_true Shared03.fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared03.fact95, Shared03.fact112⟩, realises168⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
