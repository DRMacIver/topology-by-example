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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.ManifoldArcs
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
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp1 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)
private noncomputable abbrev sp3 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp4 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp6 := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp7 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp8 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp9 := (Unit) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp10 := (Circle) ⊕ (TopologyByExample.RSWSpace)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.RSWSpace := by
  have h4 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp1)) :=
  have _h3 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition0
  have _h5 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h8 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition0
  have _h9 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact315 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic60 _ _ _ Shared02.fact323 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic61 _ _ _ Shared02.fact329 Shared00.fact375 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact332 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact337 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact339 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact336 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact13 : ¬(DiscreteTopology (sp1)) :=
  propLogic60 _ _ _ Shared02.fact320 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact333 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact15 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact17 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ Shared00.fact356 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact18 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact17 Shared00.fact373 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ Shared00.fact362 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact20 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic275 _ _ _ _ _ fact18 Shared00.fact373 Shared00.fact367 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact21 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact22 : ¬(CompactSpace (sp1)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact23 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic210 _ _ _ _ Shared00.fact373 Shared00.fact367 fact19 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact24 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact25 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic75 _ _ _ fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact26 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic75 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact27 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact328 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact28 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic98 _ _ _ Shared00.fact369 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h62 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h62
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h63 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition29
  have _h64 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic137 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact311 Shared00.fact367 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h69 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition29
  have _h70 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact313 Shared00.fact359 Shared02.fact311 Shared00.fact367 Shared02.fact316 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic117 _ _ _ Shared02.fact334 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact35 : SecondCountableTopology (sp1) :=
  propLogic61 _ _ _ Shared02.fact312 Shared00.fact360 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic60 _ _ _ Shared02.fact321 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h81 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h76 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact35 fact36 h81
  exact h76
private theorem fact38 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic75 _ _ _ Shared00.fact365 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact39 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic75 _ _ _ Shared00.fact364 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic75 _ _ _ Shared00.fact362 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic75 _ _ _ Shared00.fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic61 _ _ _ Shared02.fact308 Shared00.fact355 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic61 _ _ _ Shared02.fact313 Shared00.fact359 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty Circle := by
  have h95 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h95
private theorem fact45 : ¬(PreconnectedSpace (sp10)) :=
  have _h96 : Nonempty Circle := condition44
  have _h97 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact46 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h100 : Nonempty Circle := condition44
  have _h101 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact48 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic29 _ _ _ Shared00.fact367 fact48 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic75 _ _ _ fact49 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact52 : T1Space (sp10) :=
  propLogic61 _ _ _ Shared03.fact470 Shared00.fact374 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic60 _ _ _ Shared03.fact476 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact54 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic42 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact55 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic60 _ _ _ Shared03.fact472 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic60 _ _ _ Shared03.fact478 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic60 _ _ _ Shared03.fact485 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic60 _ _ _ Shared00.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(DiscreteTopology (sp10)) :=
  propLogic60 _ _ _ Shared03.fact455 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic60 _ _ _ Shared03.fact462 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact61 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic61 _ _ _ Shared03.fact449 Shared00.fact368 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact63 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact64 : ¬(CompactSpace (sp10)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact65 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic75 _ _ _ fact24 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic75 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic60 _ _ _ Shared00.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact68 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic98 _ _ _ Shared00.fact369 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nontrivial Circle := by
  have h146 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h146
private theorem fact70 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h147 : Nontrivial Circle := condition69
  have _h148 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic137 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact13 Shared00.fact367 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h153 : Nontrivial Circle := condition69
  have _h154 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact437 Shared00.fact359 Shared00.fact13 Shared00.fact367 fact47 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact73 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact74 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic117 _ _ _ Shared00.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : SecondCountableTopology (sp10) :=
  propLogic61 _ _ _ Shared03.fact438 Shared00.fact360 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic60 _ _ _ Shared03.fact445 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h165 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h160 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact75 fact76 h165
  exact h160
private theorem fact78 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact365 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact364 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact362 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic61 _ _ _ Shared03.fact430 Shared00.fact355 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic61 _ _ _ Shared03.fact437 Shared00.fact359 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic26 _ _ _ Shared00.fact367 fact48 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact87 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic65 _ _ _ Shared00.fact356 fact19 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact90 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic11 _ _ _ Shared00.fact369 fact48 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic7 _ _ Shared00.fact362 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h201 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h198 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared00.fact360 fact94 h201
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty Unit := by
  have h203 : Nonempty Unit := inferInstance
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty TopologyByExample.RigidRealPower := by
  have h205 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h205
private theorem fact98 : ¬(PreconnectedSpace (sp6)) :=
  have _h204 : Nonempty Unit := condition96
  have _h206 : Nonempty TopologyByExample.RigidRealPower := condition97
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact99 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h209 : Nonempty Unit := condition96
  have _h210 : Nonempty TopologyByExample.RigidRealPower := condition97
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact100 : LocallyConnectedSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact191 Shared01.fact246 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact101 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact102 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic35 _ _ _ Shared01.fact241 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact103 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact102 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact104 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact250 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact105 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact254 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact255 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact257 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact252 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(DiscreteTopology (sp6)) :=
  propLogic35 _ _ _ Shared01.fact240 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact110 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact251 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact112 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact113 : ¬(CompactSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact222 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact114 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact245 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact115 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact221 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact116 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic41 _ _ _ Shared01.fact192 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact117 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic198 _ _ _ Shared01.fact189 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nontrivial TopologyByExample.RigidRealPower := by
  have h250 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  exact h250
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h249 : Nonempty Unit := condition96
  have _h251 : Nontrivial TopologyByExample.RigidRealPower := condition118
  propLogic235 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact200 Shared01.fact229 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h256 : Nonempty Unit := condition96
  have _h257 : Nontrivial TopologyByExample.RigidRealPower := condition118
  propLogic236 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact196 Shared01.fact231 Shared01.fact200 Shared01.fact229 Shared01.fact233 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact122 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact123 : TopologyByExample.RigidSpace (sp6) :=
  have _h262 : Nonempty Unit := condition96
  have _h263 : Nontrivial TopologyByExample.RigidRealPower := condition118
  propLogic252 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact200 Shared01.fact229 Shared01.fact193 Shared01.fact219 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact124 : SecondCountableTopology (sp6) :=
  propLogic55 _ _ _ Shared01.fact195 Shared01.fact234 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact125 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic35 _ _ _ Shared01.fact242 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h270 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h265 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact124 fact125 h270
  exact h265
private theorem fact127 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact239 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact128 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact238 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact129 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact236 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact130 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic35 _ _ _ Shared01.fact235 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact131 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact178 Shared01.fact223 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact132 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic55 _ _ _ Shared01.fact196 Shared01.fact231 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty (ℕ → Bool) := by
  have h285 : Nonempty (ℕ → Bool) := inferInstance
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty ℕ := by
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  have h287 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h288
    exact (inferInstance))
  exact h287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h286 : Nonempty (ℕ → Bool) := condition133
  let : Nonempty (ℕ → Bool) := h286
  have h289 : Nonempty ℕ := condition134
  let : Nonempty ℕ := h289
  have h284 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty TopologyByExample.RigidSquare := by
  have h291 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h291
private theorem fact137 : ¬(PreconnectedSpace (sp3)) :=
  have _h290 : Nonempty ((ℕ → Bool) × (ℕ)) := condition135
  have _h292 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact138 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h295 : Nonempty ((ℕ → Bool) × (ℕ)) := condition135
  have _h296 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact139 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic60 _ _ _ Shared03.fact255 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact140 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact141 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
private theorem fact142 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic75 _ _ _ fact141 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact144 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
private theorem fact145 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact146 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact147 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h313 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
private theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic23 _ _ _ fact145 fact147 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic75 _ _ _ fact148 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic75 _ _ _ fact150 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact152 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact153 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic75 _ _ _ fact152 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact154 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
private theorem fact155 : T0Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidSquare)))
private theorem fact156 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic23 _ _ _ fact155 fact152 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidSquare)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic75 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact159 : ¬(DiscreteTopology (sp3)) :=
  propLogic60 _ _ _ Shared03.fact240 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact160 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
private theorem fact161 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic8 _ _ _ fact160 fact150 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact162 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic75 _ _ _ fact161 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact163 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact164 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact165 : ¬(CompactSpace (sp3)) :=
  propLogic60 _ _ _ Shared03.fact227 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact166 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
private theorem fact167 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
private theorem fact168 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact169 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact170 : LocallyCompactSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact253 fact169 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact171 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact172 : SigmaCompactSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact268 fact171 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic60 _ _ _ Shared03.fact261 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
private theorem fact175 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact176 : T2Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
private theorem fact177 : T1Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic21 _ _ _ _ fact175 fact177 fact147 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact179 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic62 _ _ _ Shared03.fact249 fact178 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition180 : Nontrivial TopologyByExample.RigidSquare := by
  have h371 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h371
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h370 : Nonempty ((ℕ → Bool) × (ℕ)) := condition135
  have _h372 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact270 fact175 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact183 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact184 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
private theorem fact185 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic4 _ _ _ fact183 fact184 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact186 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic66 _ _ _ fact154 fact147 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact188 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic83 _ _ _ fact185 fact187 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
private theorem fact189 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h389 : Nonempty ((ℕ → Bool) × (ℕ)) := condition135
  have _h390 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact266 fact186 Shared03.fact270 fact175 fact188 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact190 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact191 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic117 _ _ _ Shared03.fact263 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact192 : SecondCountableTopology (sp3) :=
  propLogic61 _ _ _ Shared03.fact241 fact185 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact194 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic75 _ _ _ fact193 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h403 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h396 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact192 fact194 h403
  exact h396
private theorem fact196 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
private theorem fact197 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic75 _ _ _ fact196 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact198 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
private theorem fact199 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact244 fact198 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact200 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic5 _ _ _ _ fact198 fact185 fact167 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact235 fact200 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact202 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact203 : CompletelyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic12 _ _ _ _ fact185 fact203 fact200 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact274 fact204 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact229 fact206 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact266 fact186 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : ¬(PreconnectedSpace (sp5)) :=
  have _h427 : Nonempty (ℕ → Bool) := condition133
  have _h428 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic41 _ _ _ Shared01.fact50 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact210 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h431 : Nonempty (ℕ → Bool) := condition133
  have _h432 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic41 _ _ _ Shared01.fact52 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h435 : Nonempty (ℕ → Bool) := condition133
  have _h436 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic41 _ _ _ Shared03.fact254 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact212 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact97 fact147 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h443 : Nonempty (ℕ → Bool) := condition133
  have _h444 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic35 _ _ _ fact148 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h447 : Nonempty (ℕ → Bool) := condition133
  have _h448 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic35 _ _ _ fact150 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h451 : Nonempty (ℕ → Bool) := condition133
  have _h452 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic35 _ _ _ fact152 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h455 : Nonempty (ℕ → Bool) := condition133
  have _h456 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic35 _ _ _ fact156 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h459 : Nonempty (ℕ → Bool) := condition133
  have _h460 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic41 _ _ _ Shared03.fact264 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact219 : ¬(DiscreteTopology (sp5)) :=
  have _h463 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic40 _ _ Shared03.fact203 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h466 : Nonempty (ℕ → Bool) := condition133
  have _h467 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic36 _ _ _ fact161 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h470 : Nonempty (ℕ → Bool) := condition133
  have _h471 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact200 Shared03.fact201 Shared03.fact204 fact150 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : ¬(ContractibleSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact53 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic47 _ _ _ Shared01.fact76 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact224 : CompactSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact175 fact160 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact225 : LocallyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact216 fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : SigmaCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact223 fact171 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact183 fact167 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic32 _ _ _ _ _ fact176 fact227 fact171 fact144 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact257 fact228 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic41 _ _ _ Shared03.fact204 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact232 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact233 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact234 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic11 _ _ _ fact232 fact233 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact235 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h500 : Nonempty (ℕ → Bool) := condition133
  have _h501 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact269 fact175 fact234 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h506 : Nonempty (ℕ → Bool) := condition133
  have _h507 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact269 Shared03.fact220 fact175 fact185 fact234 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h512 : Nonempty (ℕ → Bool) := condition133
  have _h513 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic47 _ _ _ Shared03.fact262 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h517 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h516 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact185 fact193 h517
  exact h516
private theorem fact241 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h518 : Nonempty (ℕ → Bool) := condition133
  have _h519 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic192 _ _ _ _ _ fact160 fact240 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact242 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h522 : Nonempty (ℕ → Bool) := condition133
  have _h523 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic36 _ _ _ fact193 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h526 : Nonempty (ℕ → Bool) := condition133
  have _h527 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic36 _ _ _ fact196 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact244 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic108 _ _ _ _ _ _ _ _ Shared03.fact175 Shared03.fact197 fact160 fact198 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact185 fact200 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : SecondCountableTopology (sp5) :=
  propLogic25 _ _ _ Shared03.fact181 fact185 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : PerfectlyNormalSpace (sp5) :=
  propLogic106 _ _ _ _ _ _ _ _ Shared03.fact175 Shared03.fact176 Shared03.fact178 fact160 fact176 fact202 Shared03.fact181 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : CompletelyNormalSpace (sp5) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp5)))
private theorem fact249 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic12 _ _ _ _ fact246 fact248 fact245 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact169 fact206 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic25 _ _ _ Shared03.fact220 fact186 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty Bool := by
  have h547 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h547
  have h546 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h547
    exact (inferInstance))
  exact h546
private theorem fact253 : ¬(PreconnectedSpace (sp7)) :=
  have _h548 : Nonempty Bool := condition252
  have _h549 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic60 _ _ _ Shared03.fact45 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h552 : Nonempty Bool := condition252
  have _h553 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic60 _ _ _ Shared03.fact46 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
private theorem fact256 : LocallyConnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact61 fact255 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic116 _ _ _ Shared03.fact44 fact147 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h562 : Nonempty Bool := condition252
  have _h563 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic75 _ _ _ fact148 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h566 : Nonempty Bool := condition252
  have _h567 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic75 _ _ _ fact150 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact261 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h570 : Nonempty Bool := condition252
  have _h571 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic75 _ _ _ fact152 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h574 : Nonempty Bool := condition252
  have _h575 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic75 _ _ _ fact156 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact263 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic267 _ _ _ _ _ fact160 fact176 fact263 fact233 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h582 : Nonempty Bool := condition252
  have _h583 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic75 _ _ _ fact264 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(DiscreteTopology (sp7)) :=
  have _h588 : Nonempty Bool := condition252
  propLogic40 _ _ fact266 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h591 : Nonempty Bool := condition252
  have _h592 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic76 _ _ _ fact161 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact70 fact171 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact270 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact66 fact167 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared03.fact73 fact177 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h602 : Nonempty Bool := condition252
  have _h603 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic76 _ _ _ fact196 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic72 _ _ _ _ _ fact269 fact270 fact271 fact272 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact274 : ¬(ContractibleSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact47 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic117 _ _ _ Shared03.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : CompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact39 fact160 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact60 fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic62 _ _ _ Shared03.fact63 fact228 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic75 _ _ _ fact178 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h619 : Nonempty Bool := condition252
  have _h620 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic232 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 fact175 fact234 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact282 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h625 : Nonempty Bool := condition252
  have _h626 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic233 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared03.fact69 fact175 fact185 fact234 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact283 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact284 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h631 : Nonempty Bool := condition252
  have _h632 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic117 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact285 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h635 : Nonempty Bool := condition252
  have _h636 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic234 _ _ _ _ _ fact160 fact240 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact286 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h639 : Nonempty Bool := condition252
  have _h640 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic76 _ _ _ fact193 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact287 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic248 _ _ _ _ _ _ _ _ Shared03.fact40 fact198 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact288 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact51 fact200 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact289 : SecondCountableTopology (sp7) :=
  propLogic1 _ _ _ Shared03.fact68 fact185 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact290 : CompletelyNormalSpace (sp7) :=
  have _h650 : Nonempty Bool := condition252
  propLogic110 _ _ _ Shared03.fact40 fact203 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact291 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic12 _ _ _ _ fact289 fact290 fact288 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact41 fact206 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact293 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact69 fact186 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact294 : ¬(PreconnectedSpace (sp8)) :=
  have _h658 : Nonempty Bool := condition252
  have _h659 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact295 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h662 : Nonempty Bool := condition252
  have _h663 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact296 : LocallyConnectedSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact61 fact255 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact297 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact298 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic75 _ _ _ fact141 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact299 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact298 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact300 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic75 _ _ _ fact148 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact301 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic75 _ _ _ fact150 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact302 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic75 _ _ _ fact152 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic75 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact304 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic75 _ _ _ fact264 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact305 : ¬(DiscreteTopology (sp8)) :=
  propLogic75 _ _ _ fact266 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact306 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic75 _ _ _ fact161 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact307 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact308 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact309 : CompactSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact39 fact160 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact310 : LocallyCompactSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact60 fact169 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact311 : SigmaCompactSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact70 fact171 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact312 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact313 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic166 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact314 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h702 : Nonempty Bool := condition252
  have _h703 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 fact175 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact315 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact316 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h708 : Nonempty Bool := condition252
  have _h709 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact69 fact186 Shared03.fact64 fact175 fact188 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact317 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact318 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic117 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact319 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ Shared03.fact39 fact160 fact240 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact320 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic75 _ _ _ fact193 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact321 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic75 _ _ _ fact196 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact322 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact53 fact198 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact323 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact51 fact200 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact324 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact76 fact204 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact41 fact206 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact326 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact69 fact186 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact327 : TopologyByExample.PathPreconnectedSpace (sp4) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact328 : PreconnectedSpace (sp4) :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact329 : TopologyByExample.CWComplexSpace (sp4) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact330 : LocallyConnectedSpace (sp4) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp4)))
private theorem fact331 : TopologyByExample.LocallyArcConnectedSpace (sp4) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact332 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact333 : ¬(DiscreteTopology (sp4)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp4)))
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic26 _ _ _ fact331 fact333 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp4)))
private theorem fact335 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact334 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact336 : LocallyPathConnectedSpace (sp4) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp4)))
private theorem fact337 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic11 _ _ _ fact336 fact333 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp4)))
private theorem fact338 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic24 _ _ _ fact328 fact333 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact339 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic7 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp4)))
private theorem fact340 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty (sp4) := by
  have h751 : Nonempty (sp4) := TopologyByExample.Sphere.nonempty
  exact h751
private theorem fact342 : ¬(IndiscreteTopology (sp4)) :=
  have _h752 : Nonempty (sp4) := condition341
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp4)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic24 _ _ _ fact328 fact342 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact344 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic10 _ _ _ fact331 fact333 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp4)))
private theorem fact345 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact346 : CompactSpace (sp4) := TopologyByExample.Sphere.compactSpace
private theorem fact347 : SigmaCompactSpace (sp4) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp4)))
private theorem fact348 : TopologicalSpace.MetrizableSpace (sp4) := TopologyByExample.Sphere.metrizableSpace
private theorem fact349 : RegularSpace (sp4) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp4)))
private theorem fact350 : T2Space (sp4) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp4)))
private theorem fact351 : T1Space (sp4) :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp4)))
private theorem fact352 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact353 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic72 _ _ _ _ _ fact347 fact349 fact351 fact352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact354 : ¬(ContractibleSpace (sp4)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp4)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact356 : LocallyCompactSpace (sp4) :=
  propLogic3 _ _ _ fact329 fact346 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp4)))
private theorem fact357 : CountablyCompactSpace (sp4) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp4)))
private theorem fact358 : BaireSpace (sp4) :=
  propLogic1 _ _ _ fact357 fact349 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp4)))
private theorem fact359 : ¬(Subsingleton (sp4)) :=
  have _h777 : Nonempty (sp4) := condition341
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp4)))
private theorem fact360 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic22 _ _ _ _ _ fact350 fact358 fact347 fact359 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp4)))
private theorem fact361 : TopologyByExample.BihomogeneousSpace (sp4) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact362 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact363 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic9 _ _ _ fact362 fact333 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp4)))
private theorem fact364 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp4)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp4)))
private theorem fact367 : TopologyByExample.FiniteDimensionalSpace (sp4) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact368 : TopologyByExample.EuclideanEmbeddable (sp4) := TopologyByExample.EuclideanEmbeddable.euclidean_subspace
private theorem fact369 : SecondCountableTopology (sp4) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (sp4)))
private theorem fact370 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic5 _ _ _ _ fact367 fact369 fact349 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp4)))
private theorem fact371 : PerfectlyNormalSpace (sp4) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp4)))
private theorem fact372 : CompletelyNormalSpace (sp4) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact369 fact372 fact370 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact374 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact375 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ fact348 fact374 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp4)))
private theorem fact376 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic3 _ _ _ fact329 fact346 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp4)))
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic83 _ _ _ fact176 fact161 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact378 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact379 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact380 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic66 _ _ _ fact379 fact147 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact381 : ¬(PreconnectedSpace (sp9)) :=
  have _h811 : Nonempty Unit := condition96
  have _h812 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact382 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h815 : Nonempty Unit := condition96
  have _h816 : Nonempty TopologyByExample.RigidSquare := condition136
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact383 : LocallyConnectedSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact191 fact255 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact384 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact385 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic35 _ _ _ fact141 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact386 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact385 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic35 _ _ _ fact148 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact388 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic35 _ _ _ fact150 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact389 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic35 _ _ _ fact152 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic35 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic35 _ _ _ fact264 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact392 : ¬(DiscreteTopology (sp9)) :=
  propLogic35 _ _ _ fact266 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact393 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic35 _ _ _ fact161 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact394 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact395 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact396 : CompactSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact175 fact160 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact397 : LocallyCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact190 fact169 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact398 : SigmaCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact197 fact171 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact399 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic41 _ _ _ Shared01.fact192 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact400 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic198 _ _ _ Shared01.fact189 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact401 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h855 : Nonempty Unit := condition96
  have _h856 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic235 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact200 fact175 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact402 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact403 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h861 : Nonempty Unit := condition96
  have _h862 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic236 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact196 fact186 Shared01.fact200 fact175 fact188 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact404 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact405 : TopologyByExample.RigidSpace (sp9) :=
  have _h867 : Nonempty Unit := condition96
  have _h868 : Nontrivial TopologyByExample.RigidSquare := condition180
  propLogic252 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact200 fact175 Shared01.fact193 fact154 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact406 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic237 _ _ _ _ _ Shared01.fact175 fact160 fact240 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact407 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic35 _ _ _ fact193 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact408 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic35 _ _ _ fact196 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact409 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact186 fact198 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact410 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact183 fact200 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact411 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact201 fact204 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact412 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact178 fact206 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact413 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic55 _ _ _ Shared01.fact196 fact186 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact414 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact415 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact416 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact418 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact417 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact419 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact420 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact421 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic66 _ _ _ fact419 fact420 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact422 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact421 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact423 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact424 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact423 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact425 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact426 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic24 _ _ _ fact414 fact425 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact427 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic65 _ _ _ fact418 fact426 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact428 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact429 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact430 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact431 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact432 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact433 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact434 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact435 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact436 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact437 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic32 _ _ _ _ _ fact419 fact437 fact436 fact433 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact439 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact440 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact429 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact441 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic21 _ _ _ _ fact414 fact439 fact440 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact442 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact443 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact442 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact444 : TopologyByExample.EuclideanEmbeddable TopologyByExample.TopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact445 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact446 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic23 _ _ _ fact414 fact442 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact447 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic83 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact448 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact443 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact449 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h935 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h934 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic65 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact414 fact416 h935
  exact h934
private theorem fact451 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact452 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact453 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic31 _ _ _ _ _ fact436 fact452 fact439 fact431 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact454 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact455 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ _ fact454 fact445 fact452 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact456 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact457 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact458 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic12 _ _ _ _ fact445 fact457 fact455 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact459 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition460 : Nonempty unitInterval := by
  have h956 : Nonempty unitInterval := inferInstance
  exact h956
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition461 : Nonempty (unitInterval ⊕ unitInterval) := by
  have h957 : Nonempty unitInterval := condition460
  let : Nonempty unitInterval := h957
  have h955 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  exact h955
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition462 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := by
  have h958 : Nonempty (unitInterval ⊕ unitInterval) := condition461
  let : Nonempty (unitInterval ⊕ unitInterval) := h958
  have h954 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
  exact h954
private theorem fact463 : ¬(PreconnectedSpace (sp2)) :=
  have _h953 : Nonempty (ℕ → Bool) := condition133
  have _h959 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition462
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact464 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h962 : Nonempty (ℕ → Bool) := condition133
  have _h963 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition462
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact465 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic149 _ _ _ Shared03.fact254 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact466 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact463 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact467 : T1Space ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact364 Shared02.fact180 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact468 : T1Space (sp2) :=
  propLogic150 _ _ _ Shared03.fact201 fact467 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact469 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact371 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact470 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic151 _ _ _ fact469 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact471 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic42 _ _ _ fact468 fact470 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact472 : ¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact366 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact473 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic151 _ _ _ fact472 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact474 : ¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact373 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact475 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic151 _ _ _ fact474 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact476 : ¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact380 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic151 _ _ _ fact476 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact478 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic149 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact479 : ¬(DiscreteTopology (sp2)) :=
  propLogic149 _ _ _ Shared03.fact203 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact480 : ¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact358 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact481 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic151 _ _ _ fact480 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact482 : TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact338 Shared01.fact337 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact483 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic150 _ _ _ Shared03.fact245 fact482 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact484 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact464 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact485 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact463 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact486 : CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact324 Shared02.fact125 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact487 : CompactSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact175 fact486 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact488 : LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact351 Shared01.fact350 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact489 : LocallyCompactSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact216 fact488 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact490 : SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact363 Shared01.fact362 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact491 : SigmaCompactSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact223 fact490 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact492 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic149 _ _ _ Shared03.fact257 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact493 : ¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic45 _ _ _ Shared01.fact346 Shared01.fact345 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact494 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic200 _ _ _ Shared03.fact204 fact493 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact495 : LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact353 Shared02.fact159 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact496 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h1028 : Nonempty (ℕ → Bool) := condition133
  have _h1029 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition462
  propLogic135 _ _ _ Shared03.fact254 fact495 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact497 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact496 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact498 : SecondCountableTopology (unitInterval ⊕ unitInterval) :=
  propLogic77 _ _ Shared02.fact140 Shared02.fact140 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact499 : SecondCountableTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ fact498 Shared02.fact140 («conditional_rule.sum-second-countable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact500 : SecondCountableTopology (sp2) :=
  propLogic150 _ _ _ Shared03.fact181 fact499 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact501 : ¬(TopologyByExample.OpenOrbitsSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic41 _ _ _ Shared01.fact356 («conditional_rule.sum-open-orbits» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact502 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic151 _ _ _ fact501 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact503 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic83 _ _ _ fact500 fact502 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact504 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact505 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic154 _ _ _ Shared03.fact262 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1051 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1050 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := propLogic155 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared01.fact324 Shared02.fact125 Shared01.fact348 Shared01.fact347 h1051
    exact h1050
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1052 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (unitInterval ⊕ unitInterval) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)))
    have h1049 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic170 (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact175 fact486 Shared03.fact230 fact506 h1052
    exact h1049
private theorem fact508 : TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact334 Shared02.fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact509 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic150 _ _ _ Shared03.fact184 fact508 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact510 : TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact333 Shared01.fact332 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact511 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact442 fact510 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact512 : TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact336 Shared01.fact335 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact513 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact447 fact512 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact514 : TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact331 Shared01.fact330 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact515 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact185 fact514 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact516 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact377 Shared01.fact376 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact517 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact483 fact516 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact518 : TopologicalSpace.IsCompletelyMetrizableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact328 Shared02.fact127 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact519 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact169 fact518 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact520 : TopologicalSpace.SeparableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic55 _ _ _ Shared01.fact361 Shared02.fact177 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact521 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic150 _ _ _ Shared03.fact220 fact520 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition522 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h1082 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1082
private theorem fact523 : ¬(PreconnectedSpace (sp0)) :=
  have _h1083 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition522
  have _h1084 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact524 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1087 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition522
  have _h1088 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic56 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact525 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact14 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact526 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact523 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact527 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact526 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact528 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact17 Shared00.fact375 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact529 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact28 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact530 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact532 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact533 : ¬(DiscreteTopology (sp0)) :=
  propLogic41 _ _ _ Shared01.fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact534 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact29 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact535 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic55 _ _ _ Shared01.fact19 Shared00.fact368 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact536 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact524 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact537 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact523 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact538 : ¬(CompactSpace (sp0)) :=
  propLogic35 _ _ _ fact21 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact539 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic35 _ _ _ fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact540 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic35 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact541 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact542 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic59 _ _ _ Shared00.fact369 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h1127 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1127
private theorem fact544 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1128 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition543
  have _h1129 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact10 Shared00.fact367 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact545 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact544 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact546 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1134 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition543
  have _h1135 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact12 Shared00.fact359 Shared01.fact10 Shared00.fact367 Shared01.fact15 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact547 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact545 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact548 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic36 _ _ _ Shared00.fact372 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact549 : SecondCountableTopology (sp0) :=
  propLogic55 _ _ _ Shared01.fact11 Shared00.fact360 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact550 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic41 _ _ _ Shared01.fact24 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1146 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1141 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact549 fact550 h1146
  exact h1141
private theorem fact552 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic35 _ _ _ Shared00.fact365 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact553 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic35 _ _ _ Shared00.fact364 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact554 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic35 _ _ _ Shared00.fact362 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact555 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic35 _ _ _ Shared00.fact361 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact556 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact7 Shared00.fact355 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact557 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic55 _ _ _ Shared01.fact12 Shared00.fact359 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact22, fact25, fact26, fact27, fact28, fact30, fact31, fact32, fact33, fact34, fact37, fact36, fact38, fact39, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact22) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact37) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact42, fact43⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact45, fact46, fact50, fact51, fact54, fact53, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact70, fact71, fact72, fact73, fact74, fact77, fact76, fact78, fact79, fact80, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact45) (dec_false fact46) (dec_false fact50) (dec_false fact51) (dec_false fact54) (dec_false fact53) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact77) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact82, fact83⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact84, fact85, fact49, fact86, fact87, Shared00.fact375, Shared00.fact367, Shared00.fact366, fact19, fact88, fact48, Shared00.fact371, Shared00.fact368, fact89, fact90, fact21, fact24, fact20, Shared00.fact370, Shared00.fact369, fact91, fact92, fact47, fact93, Shared00.fact372, fact95, fact94, Shared00.fact365, Shared00.fact364, Shared00.fact362, Shared00.fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact84) (dec_false fact85) (dec_false fact49) (dec_false fact86) (dec_false fact87) (dec_true Shared00.fact375) (dec_true Shared00.fact367) (dec_true Shared00.fact366) (dec_false fact19) (dec_false fact88) (dec_false fact48) (dec_true Shared00.fact371) (dec_true Shared00.fact368) (dec_false fact89) (dec_false fact90) (dec_false fact21) (dec_false fact24) (dec_false fact20) (dec_false Shared00.fact370) (dec_true Shared00.fact369) (dec_false fact91) (dec_false fact92) (dec_false fact47) (dec_false fact93) (dec_false Shared00.fact372) (dec_false fact95) (dec_false fact94) (dec_false Shared00.fact365) (dec_false Shared00.fact364) (dec_false Shared00.fact362) (dec_false Shared00.fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared00.fact355, Shared00.fact359⟩, realises28⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨fact98, fact99, fact100, fact101, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact102, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact119, fact120, fact121, fact122, fact123, fact126, fact125, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact102) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact126) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact131, fact132⟩, realises51⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact137, fact138, fact139, fact140, fact143, fact149, fact151, fact153, fact157, fact158, fact159, fact162, fact142, fact163, fact164, fact165, fact170, fact172, fact173, fact179, fact181, fact182, fact189, fact190, fact191, fact195, fact194, fact197, fact199, fact201, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact162) (dec_false fact142) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact170) (dec_true fact172) (dec_false fact173) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact195) (dec_false fact194) (dec_false fact197) (dec_true fact199) (dec_true fact201) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact207, fact208⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact229, fact230, fact235, fact236, fact237, fact238, fact239, fact241, fact242, fact243, fact244, fact245, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_false fact229) (dec_false fact230) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_true fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact250, fact251⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact253, fact254, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact265, fact267, fact268, fact273, fact274, fact275, fact276, fact277, fact269, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact272, fact287, fact288, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact253) (dec_false fact254) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_true fact269) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact272) (dec_true fact287) (dec_true fact288) (dec_true fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact292, fact293⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact294, fact295, fact296, fact297, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact298, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact298) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact325, fact326⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact328, fact327, fact330, fact334, fact335, fact337, fact338, fact339, fact343, fact344, fact333, fact345, fact353, fact354, fact355, fact346, fact356, fact347, fact360, fact363, fact362, fact361, fact364, fact340, fact365, fact332, fact366, fact352, fact367, fact370, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact328) (dec_true fact327) (dec_true fact330) (dec_false fact334) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact343) (dec_false fact344) (dec_false fact333) (dec_false fact345) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact346) (dec_true fact356) (dec_true fact347) (dec_false fact360) (dec_false fact363) (dec_true fact362) (dec_true fact361) (dec_true fact364) (dec_false fact340) (dec_false fact365) (dec_false fact332) (dec_false fact366) (dec_false fact352) (dec_true fact367) (dec_true fact370) (dec_true fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact375, fact376⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨fact175, fact145, fact255, fact377, fact146, fact148, fact150, fact152, fact156, fact264, fact266, fact161, fact141, fact144, fact174, fact160, fact169, fact171, fact228, fact178, fact234, fact378, fact188, fact380, fact154, fact240, fact193, fact196, fact198, fact200, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true fact175) (dec_true fact145) (dec_true fact255) (dec_false fact377) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact156) (dec_false fact264) (dec_false fact266) (dec_false fact161) (dec_false fact141) (dec_true fact144) (dec_true fact174) (dec_true fact160) (dec_true fact169) (dec_true fact171) (dec_false fact228) (dec_false fact178) (dec_false fact234) (dec_false fact378) (dec_false fact188) (dec_false fact380) (dec_true fact154) (dec_false fact240) (dec_false fact193) (dec_false fact196) (dec_true fact198) (dec_true fact200) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨fact206, fact186⟩, realises100⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact381, fact382, fact383, fact384, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact385, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact385) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact412, fact413⟩, realises101⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact414, fact415, fact416, fact421, fact422, fact420, fact423, fact424, fact426, fact427, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact438, fact441, fact442, fact443, fact447, fact448, fact449, fact450, fact451, fact453, fact454, fact455, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact421) (dec_false fact422) (dec_false fact420) (dec_false fact423) (dec_false fact424) (dec_false fact426) (dec_false fact427) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact438) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact417, fact459⟩, realises110⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact463, fact464, fact465, fact466, fact471, fact470, fact473, fact475, fact477, fact478, fact479, fact481, fact483, fact484, fact485, fact487, fact489, fact491, fact492, fact494, fact496, fact497, fact503, fact504, fact505, fact507, fact509, fact511, fact513, fact515, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact471) (dec_false fact470) (dec_false fact473) (dec_false fact475) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact481) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_true fact487) (dec_true fact489) (dec_true fact491) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact497) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact507) (dec_true fact509) (dec_true fact511) (dec_true fact513) (dec_true fact515) (dec_true fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact519, fact521⟩, realises163⟩
-- 0000010000001000000100000000000: sum(arcless-hereditarily-decomposable-continuum, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact544, fact545, fact546, fact547, fact548, fact551, fact550, fact552, fact553, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact551) (dec_false fact550) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact556, fact557⟩, realises203⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
