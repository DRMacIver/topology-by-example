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
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.Sum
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
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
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
private noncomputable abbrev sp0 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)
private noncomputable abbrev sp2 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp3 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev sp4 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp5 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp6 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp7 := (Circle) ⊕ (TopologyByExample.RSWSpace)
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
private theorem fact2 : ¬(PreconnectedSpace (sp0)) :=
  have _h3 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition0
  have _h5 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h8 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition0
  have _h9 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact330 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic92 _ _ _ Shared02.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact8 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact349 Shared03.fact355 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact345 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact351 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact13 : ¬(DiscreteTopology (sp0)) :=
  propLogic92 _ _ _ Shared02.fact335 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact346 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact15 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact17 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic4 _ _ Shared03.fact340 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact18 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic9 _ _ _ fact17 Shared03.fact353 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared03.fact346 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact20 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic243 _ _ _ _ _ fact18 Shared03.fact353 Shared03.fact351 fact19 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact21 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact22 : ¬(CompactSpace (sp0)) :=
  propLogic94 _ _ _ fact21 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact23 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic186 _ _ _ _ Shared03.fact353 Shared03.fact351 fact19 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact24 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact25 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic94 _ _ _ fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact26 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic94 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact27 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact344 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact28 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
private theorem fact29 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic102 _ _ _ fact28 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h62 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h62
private theorem fact31 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h63 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition30
  have _h64 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact326 Shared03.fact351 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact32 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h69 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition30
  have _h70 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic228 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact328 Shared03.fact343 Shared02.fact326 Shared03.fact351 Shared02.fact331 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact34 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact32 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic116 _ _ _ Shared02.fact348 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact36 : SecondCountableTopology (sp0) :=
  propLogic91 _ _ _ Shared02.fact327 Shared03.fact344 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact37 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic92 _ _ _ Shared02.fact336 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h81 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h76 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact36 fact37 h81
  exact h76
private theorem fact39 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact349 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact348 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact346 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact323 Shared03.fact339 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact44 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact328 Shared03.fact343 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty Circle := by
  have h95 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h95
private theorem fact46 : ¬(PreconnectedSpace (sp7)) :=
  have _h96 : Nonempty Circle := condition45
  have _h97 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h100 : Nonempty Circle := condition45
  have _h101 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact49 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic76 _ _ _ Shared03.fact351 fact49 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic94 _ _ _ fact50 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact53 : T1Space (sp7) :=
  propLogic91 _ _ _ Shared02.fact456 Shared03.fact354 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact101 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact55 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact56 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact100 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact102 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact104 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact96 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(DiscreteTopology (sp7)) :=
  propLogic92 _ _ _ Shared02.fact445 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact94 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic2 _ _ Shared03.fact351 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
private theorem fact63 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic91 _ _ _ Shared02.fact439 fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact65 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact66 : ¬(CompactSpace (sp7)) :=
  propLogic94 _ _ _ fact21 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic94 _ _ _ fact24 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact68 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic94 _ _ _ fact20 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact69 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic92 _ _ _ Shared00.fact93 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact70 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic102 _ _ _ fact28 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nontrivial Circle := by
  have h148 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h148
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h149 : Nontrivial Circle := condition71
  have _h150 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact68 Shared03.fact351 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h155 : Nontrivial Circle := condition71
  have _h156 : Nonempty TopologyByExample.RSWSpace := condition1
  propLogic204 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact430 Shared03.fact343 Shared00.fact68 Shared03.fact351 fact48 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact76 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic116 _ _ _ Shared00.fact95 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : SecondCountableTopology (sp7) :=
  propLogic91 _ _ _ Shared02.fact431 Shared03.fact344 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic92 _ _ _ Shared02.fact436 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h167 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h162 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact77 fact78 h167
  exact h162
private theorem fact80 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact349 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact348 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact346 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact83 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic91 _ _ _ Shared02.fact423 Shared03.fact339 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact85 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic91 _ _ _ Shared02.fact430 Shared03.fact343 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact86 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic27 _ _ _ Shared03.fact351 fact49 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact86 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact90 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic45 _ _ _ Shared03.fact340 fact19 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic77 _ _ fact28 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic12 _ _ _ fact28 fact49 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
private theorem fact98 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared03.fact346 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h205 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h202 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared03.fact344 fact98 h205
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty (ℕ → Bool) := by
  have h208 : Nonempty (ℕ → Bool) := inferInstance
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty ℕ := by
  have h211 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h211
  have h210 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h211
    exact (inferInstance))
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h209 : Nonempty (ℕ → Bool) := condition100
  let : Nonempty (ℕ → Bool) := h209
  have h212 : Nonempty ℕ := condition101
  let : Nonempty ℕ := h212
  have h207 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty TopologyByExample.RigidSquare := by
  have h214 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h214
private theorem fact104 : ¬(PreconnectedSpace (sp2)) :=
  have _h213 : Nonempty ((ℕ → Bool) × (ℕ)) := condition102
  have _h215 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact105 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h218 : Nonempty ((ℕ → Bool) × (ℕ)) := condition102
  have _h219 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact106 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact161 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact107 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact108 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic94 _ _ _ Shared01.fact270 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact109 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact110 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact299 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact111 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact294 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact112 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact300 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact302 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact114 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact174 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact115 : ¬(DiscreteTopology (sp2)) :=
  propLogic92 _ _ _ Shared03.fact151 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact116 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact295 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact117 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact118 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact119 : ¬(CompactSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact127 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact120 : LocallyCompactSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact159 Shared01.fact291 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact121 : SigmaCompactSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact179 Shared01.fact297 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact122 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact123 : T1Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ Shared01.fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact124 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic29 _ _ _ _ Shared01.fact268 fact123 Shared01.fact278 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact125 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic93 _ _ _ Shared03.fact153 fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nontrivial TopologyByExample.RigidSquare := by
  have h263 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h263
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h262 : Nonempty ((ℕ → Bool) × (ℕ)) := condition102
  have _h264 : Nontrivial TopologyByExample.RigidSquare := condition126
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact184 Shared01.fact268 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h269 : Nonempty ((ℕ → Bool) × (ℕ)) := condition102
  have _h270 : Nontrivial TopologyByExample.RigidSquare := condition126
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact177 Shared01.fact296 Shared03.fact184 Shared01.fact268 Shared01.fact280 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic116 _ _ _ Shared03.fact172 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact132 : SecondCountableTopology (sp2) :=
  propLogic91 _ _ _ Shared03.fact175 Shared01.fact274 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact133 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic94 _ _ _ Shared01.fact289 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h281 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h276 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact132 fact133 h281
  exact h276
private theorem fact135 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic94 _ _ _ Shared01.fact284 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact136 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact152 Shared01.fact281 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact137 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact145 Shared01.fact283 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact138 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact188 Shared01.fact301 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact139 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact130 Shared01.fact264 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact140 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic91 _ _ _ Shared03.fact177 Shared01.fact296 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact141 : ¬(PreconnectedSpace (sp4)) :=
  have _h295 : Nonempty (ℕ → Bool) := condition100
  have _h296 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic44 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact142 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h299 : Nonempty (ℕ → Bool) := condition100
  have _h300 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic44 _ _ _ Shared02.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h303 : Nonempty (ℕ → Bool) := condition100
  have _h304 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic44 _ _ _ Shared03.fact160 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact144 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic139 _ _ _ Shared02.fact60 Shared01.fact278 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact145 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h311 : Nonempty (ℕ → Bool) := condition100
  have _h312 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic48 _ _ _ Shared01.fact299 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact147 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h315 : Nonempty (ℕ → Bool) := condition100
  have _h316 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic48 _ _ _ Shared01.fact294 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact148 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h319 : Nonempty (ℕ → Bool) := condition100
  have _h320 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic48 _ _ _ Shared01.fact300 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h323 : Nonempty (ℕ → Bool) := condition100
  have _h324 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic48 _ _ _ Shared01.fact302 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h327 : Nonempty (ℕ → Bool) := condition100
  have _h328 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic44 _ _ _ Shared03.fact173 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(DiscreteTopology (sp4)) :=
  have _h331 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic40 _ _ Shared03.fact139 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact152 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h334 : Nonempty (ℕ → Bool) := condition100
  have _h335 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic41 _ _ _ Shared01.fact295 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact153 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h338 : Nonempty (ℕ → Bool) := condition100
  have _h339 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic43 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact163 Shared03.fact137 Shared03.fact140 Shared01.fact294 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact154 : ¬(ContractibleSpace (sp4)) :=
  propLogic44 _ _ _ Shared02.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic55 _ _ _ Shared02.fact39 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact156 : CompactSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact134 Shared01.fact261 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact157 : LocallyCompactSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact156 Shared01.fact291 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact158 : SigmaCompactSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact164 Shared01.fact297 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact159 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic9 _ _ _ Shared01.fact272 Shared01.fact282 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact160 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic56 _ _ _ _ _ Shared01.fact285 fact159 Shared01.fact297 Shared01.fact269 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic53 _ _ _ Shared03.fact166 fact160 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic44 _ _ _ Shared03.fact140 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact163 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ Shared01.fact275 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact164 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact165 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic12 _ _ _ fact164 Shared01.fact271 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact166 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h366 : Nonempty (ℕ → Bool) := condition100
  have _h367 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact180 Shared01.fact268 fact165 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact167 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact168 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h372 : Nonempty (ℕ → Bool) := condition100
  have _h373 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic37 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact176 Shared01.fact268 Shared01.fact274 fact165 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact169 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact170 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h378 : Nonempty (ℕ → Bool) := condition100
  have _h379 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact171 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h382 : Nonempty (ℕ → Bool) := condition100
  have _h383 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic46 _ _ _ _ _ Shared01.fact261 Shared01.fact290 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact172 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h386 : Nonempty (ℕ → Bool) := condition100
  have _h387 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic41 _ _ _ Shared01.fact289 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h390 : Nonempty (ℕ → Bool) := condition100
  have _h391 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic41 _ _ _ Shared01.fact284 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic42 _ _ _ _ _ _ _ _ Shared03.fact134 Shared03.fact135 Shared01.fact261 Shared01.fact281 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact144 Shared01.fact283 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact176 : SecondCountableTopology (sp4) :=
  propLogic34 _ _ _ Shared03.fact136 Shared01.fact274 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact177 : PerfectlyNormalSpace (sp4) :=
  propLogic35 _ _ _ _ _ _ _ _ Shared03.fact134 Shared03.fact162 Shared02.fact50 Shared01.fact261 Shared01.fact285 Shared01.fact265 Shared03.fact136 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : CompletelyNormalSpace (sp4) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact179 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic19 _ _ _ _ fact176 fact178 fact175 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact180 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact128 Shared01.fact264 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact181 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic34 _ _ _ Shared03.fact176 Shared01.fact296 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty Bool := by
  have h411 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h411
  have h410 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h411
    exact (inferInstance))
  exact h410
private theorem fact183 : ¬(PreconnectedSpace (sp5)) :=
  have _h412 : Nonempty Bool := condition182
  have _h413 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic92 _ _ _ Shared03.fact45 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact184 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h416 : Nonempty Bool := condition182
  have _h417 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic92 _ _ _ Shared03.fact46 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact185 : LocallyConnectedSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact61 Shared01.fact292 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact186 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic115 _ _ _ Shared03.fact44 Shared01.fact278 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact188 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h426 : Nonempty Bool := condition182
  have _h427 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic94 _ _ _ Shared01.fact299 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact189 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h430 : Nonempty Bool := condition182
  have _h431 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic94 _ _ _ Shared01.fact294 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact190 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h434 : Nonempty Bool := condition182
  have _h435 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic94 _ _ _ Shared01.fact300 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h438 : Nonempty Bool := condition182
  have _h439 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic94 _ _ _ Shared01.fact302 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact192 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h442 : Nonempty Bool := condition182
  have _h443 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic94 _ _ _ Shared01.fact287 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : ¬(DiscreteTopology (sp5)) :=
  have _h446 : Nonempty Bool := condition182
  propLogic40 _ _ Shared01.fact288 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact194 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h449 : Nonempty Bool := condition182
  have _h450 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic118 _ _ _ Shared01.fact295 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact195 : SigmaCompactSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact70 Shared01.fact297 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact196 : RegularSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact66 Shared01.fact282 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact197 : T1Space (sp5) :=
  propLogic9 _ _ _ Shared03.fact73 fact123 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact198 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h460 : Nonempty Bool := condition182
  have _h461 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic118 _ _ _ Shared01.fact284 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic81 _ _ _ _ _ fact195 fact196 fact197 fact198 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact200 : ¬(ContractibleSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact47 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic116 _ _ _ Shared03.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact202 : CompactSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact39 Shared01.fact261 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact203 : LocallyCompactSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact60 Shared01.fact291 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic93 _ _ _ Shared03.fact63 fact160 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic94 _ _ _ fact124 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h477 : Nonempty Bool := condition182
  have _h478 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared01.fact268 fact165 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h483 : Nonempty Bool := condition182
  have _h484 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared03.fact69 Shared01.fact268 Shared01.fact274 fact165 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h489 : Nonempty Bool := condition182
  have _h490 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic116 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h493 : Nonempty Bool := condition182
  have _h494 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic215 _ _ _ _ _ Shared01.fact261 Shared01.fact290 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact212 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h497 : Nonempty Bool := condition182
  have _h498 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic118 _ _ _ Shared01.fact289 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact213 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic231 _ _ _ _ _ _ _ _ Shared03.fact40 Shared01.fact281 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact214 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact51 Shared01.fact283 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : SecondCountableTopology (sp5) :=
  propLogic9 _ _ _ Shared03.fact68 Shared01.fact274 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : CompletelyNormalSpace (sp5) :=
  have _h508 : Nonempty Bool := condition182
  propLogic109 _ _ _ Shared03.fact40 Shared01.fact266 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic19 _ _ _ _ fact215 fact216 fact214 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact41 Shared01.fact264 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact219 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact69 Shared01.fact296 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : ¬(PreconnectedSpace (sp6)) :=
  have _h516 : Nonempty Bool := condition182
  have _h517 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h520 : Nonempty Bool := condition182
  have _h521 : Nonempty TopologyByExample.RigidSquare := condition103
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : LocallyConnectedSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact61 Shared01.fact292 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic94 _ _ _ Shared01.fact270 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact299 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact294 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact300 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact302 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact287 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : ¬(DiscreteTopology (sp6)) :=
  propLogic94 _ _ _ Shared01.fact288 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact232 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact295 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact235 : CompactSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact39 Shared01.fact261 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : LocallyCompactSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact60 Shared01.fact291 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact237 : SigmaCompactSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact70 Shared01.fact297 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic159 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact240 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h560 : Nonempty Bool := condition182
  have _h561 : Nontrivial TopologyByExample.RigidSquare := condition126
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared01.fact268 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact242 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h566 : Nonempty Bool := condition182
  have _h567 : Nontrivial TopologyByExample.RigidSquare := condition126
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact69 Shared01.fact296 Shared03.fact64 Shared01.fact268 Shared01.fact280 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic116 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact39 Shared01.fact261 Shared01.fact290 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic94 _ _ _ Shared01.fact289 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact284 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact53 Shared01.fact281 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact51 Shared01.fact283 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact76 Shared01.fact301 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact41 Shared01.fact264 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic91 _ _ _ Shared03.fact69 Shared01.fact296 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : TopologyByExample.PathPreconnectedSpace (sp3) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact254 : PreconnectedSpace (sp3) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact255 : TopologyByExample.CWComplexSpace (sp3) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact256 : LocallyConnectedSpace (sp3) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp3)))
private theorem fact257 : TopologyByExample.LocallyArcConnectedSpace (sp3) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact258 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact259 : ¬(DiscreteTopology (sp3)) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp3)))
private theorem fact260 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic27 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp3)))
private theorem fact261 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact262 : LocallyPathConnectedSpace (sp3) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp3)))
private theorem fact263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic12 _ _ _ fact262 fact259 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp3)))
private theorem fact264 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic31 _ _ _ fact254 fact259 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic5 _ _ fact264 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp3)))
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty (sp3) := by
  have h609 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  exact h609
private theorem fact268 : ¬(IndiscreteTopology (sp3)) :=
  have _h610 : Nonempty (sp3) := condition267
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic31 _ _ _ fact254 fact268 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact270 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic25 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp3)))
private theorem fact271 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact272 : CompactSpace (sp3) := TopologyByExample.Sphere.compactSpace
private theorem fact273 : SigmaCompactSpace (sp3) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp3)))
private theorem fact274 : TopologicalSpace.MetrizableSpace (sp3) := TopologyByExample.Sphere.metrizableSpace
private theorem fact275 : RegularSpace (sp3) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp3)))
private theorem fact276 : T2Space (sp3) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact277 : T1Space (sp3) :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp3)))
private theorem fact278 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact279 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic81 _ _ _ _ _ fact273 fact275 fact277 fact278 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact280 : ¬(ContractibleSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact281 : ¬(TopologyByExample.FixedPointProperty (sp3)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact282 : LocallyCompactSpace (sp3) :=
  propLogic20 _ _ _ fact255 fact272 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp3)))
private theorem fact283 : CountablyCompactSpace (sp3) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp3)))
private theorem fact284 : BaireSpace (sp3) :=
  propLogic9 _ _ _ fact283 fact275 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp3)))
private theorem fact285 : ¬(Subsingleton (sp3)) :=
  have _h635 : Nonempty (sp3) := condition267
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact286 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic72 _ _ _ _ _ fact276 fact284 fact273 fact285 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
private theorem fact287 : TopologyByExample.BihomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact288 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact289 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic24 _ _ _ fact288 fact259 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp3)))
private theorem fact290 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact291 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact292 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp3)))
private theorem fact293 : TopologyByExample.FiniteDimensionalSpace (sp3) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact294 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic20 _ _ _ fact255 fact272 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp3)))
private theorem fact295 : SecondCountableTopology (sp3) :=
  propLogic21 _ _ _ fact274 fact294 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (sp3)))
private theorem fact296 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic22 _ _ _ _ fact293 fact295 fact275 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp3)))
private theorem fact297 : PerfectlyNormalSpace (sp3) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact298 : CompletelyNormalSpace (sp3) :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic19 _ _ _ _ fact295 fact298 fact296 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact300 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic9 _ _ _ fact274 fact300 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp3)))
private theorem fact302 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic225 _ _ Shared00.fact84 Shared00.fact84 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact303 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic5 _ _ Shared00.fact394 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact304 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic68 _ _ Shared00.fact85 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact305 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h667 : Nonempty Circle := condition45
  have _h668 : Nonempty Circle := condition45
  propLogic68 _ _ Shared00.fact95 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact306 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic70 _ _ _ Shared01.fact285 Shared01.fact295 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact307 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact308 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic4 _ _ Shared01.fact267 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact309 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic71 _ _ _ fact308 Shared01.fact278 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact310 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact311 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact312 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact313 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact314 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact315 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact317 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic71 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact318 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact319 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact320 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact321 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact322 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic31 _ _ _ fact310 fact321 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic45 _ _ _ fact314 fact322 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact324 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact325 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact326 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact327 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact328 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact329 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact330 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact331 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact332 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact333 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact334 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic56 _ _ _ _ _ fact315 fact333 fact332 fact329 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact335 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact336 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact337 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic29 _ _ _ _ fact310 fact335 fact336 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact340 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact341 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic20 _ _ _ fact314 fact340 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact342 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic21 _ _ _ fact314 fact341 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact343 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic49 _ _ _ fact310 fact338 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact344 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic70 _ _ _ fact342 fact343 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact345 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact346 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h731 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h730 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic45 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact310 fact312 h731
  exact h730
private theorem fact348 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact349 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact350 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic38 _ _ _ _ _ fact332 fact349 fact335 fact327 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact351 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact352 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic22 _ _ _ _ fact351 fact342 fact349 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact353 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact354 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic19 _ _ _ _ fact342 fact354 fact352 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition356 : Nonempty unitInterval := by
  have h750 : Nonempty unitInterval := inferInstance
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition357 : Nonempty (unitInterval ⊕ unitInterval) := by
  have h751 : Nonempty unitInterval := condition356
  let : Nonempty unitInterval := h751
  have h749 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition358 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := by
  have h752 : Nonempty (unitInterval ⊕ unitInterval) := condition357
  let : Nonempty (unitInterval ⊕ unitInterval) := h752
  have h748 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
  exact h748
private theorem fact359 : ¬(PreconnectedSpace (sp1)) :=
  have _h747 : Nonempty (ℕ → Bool) := condition100
  have _h753 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition358
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact360 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h756 : Nonempty (ℕ → Bool) := condition100
  have _h757 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition358
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact361 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic153 _ _ _ Shared03.fact160 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact362 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact363 : T1Space ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact378 Shared02.fact296 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact364 : T1Space (sp1) :=
  propLogic152 _ _ _ Shared03.fact137 fact363 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact365 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact380 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact366 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic154 _ _ _ fact365 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact367 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic0 _ _ _ fact364 fact366 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact368 : ¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact379 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact369 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic154 _ _ _ fact368 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact370 : ¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact371 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic154 _ _ _ fact370 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact372 : ¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact385 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic154 _ _ _ fact372 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic153 _ _ _ Shared03.fact173 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact375 : ¬(DiscreteTopology (sp1)) :=
  propLogic153 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact376 : ¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact374 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact377 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic154 _ _ _ fact376 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact378 : TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact363 Shared01.fact362 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact379 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic152 _ _ _ Shared02.fact40 fact378 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact380 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact381 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact382 : CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact353 Shared02.fact209 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact383 : CompactSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact134 fact382 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact384 : LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact369 Shared01.fact368 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact385 : LocallyCompactSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact156 fact384 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact386 : SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact377 Shared01.fact376 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact387 : SigmaCompactSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact164 fact386 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact388 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic153 _ _ _ Shared03.fact166 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact389 : ¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact365 Shared01.fact364 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact390 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic180 _ _ _ Shared03.fact140 fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact391 : LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact370 Shared02.fact255 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact392 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h822 : Nonempty (ℕ → Bool) := condition100
  have _h823 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition358
  propLogic137 _ _ _ Shared03.fact160 fact391 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact393 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact394 : SecondCountableTopology (unitInterval ⊕ unitInterval) :=
  propLogic84 _ _ Shared02.fact228 Shared02.fact228 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact395 : SecondCountableTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ fact394 Shared02.fact228 («conditional_rule.sum-second-countable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact396 : SecondCountableTopology (sp1) :=
  propLogic152 _ _ _ Shared03.fact136 fact395 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact397 : ¬(TopologyByExample.OpenOrbitsSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic44 _ _ _ Shared01.fact373 («conditional_rule.sum-open-orbits» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact398 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic154 _ _ _ fact397 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact399 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic70 _ _ _ fact396 fact398 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact400 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact401 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic175 _ _ _ Shared03.fact171 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h845 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h844 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := propLogic190 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared01.fact353 Shared02.fact209 Shared01.fact367 Shared01.fact366 h845
    exact h844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h846 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (unitInterval ⊕ unitInterval) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)))
    have h843 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic166 (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact134 fact382 Shared03.fact131 fact402 h846
    exact h843
private theorem fact404 : TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact359 Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact405 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic152 _ _ _ Shared03.fact143 fact404 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact406 : TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact358 Shared01.fact357 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact407 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic152 _ _ _ Shared02.fact36 fact406 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact408 : TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact361 Shared01.fact360 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact409 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic152 _ _ _ Shared02.fact37 fact408 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact410 : TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact356 Shared01.fact355 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact411 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact144 fact410 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact412 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact384 Shared01.fact383 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic152 _ _ _ Shared02.fact67 fact412 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact354 Shared02.fact211 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact415 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact128 fact414 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact416 : TopologicalSpace.SeparableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic57 _ _ _ Shared01.fact375 Shared02.fact290 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact417 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic152 _ _ _ Shared03.fact176 fact416 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact22, fact25, fact26, fact27, fact29, fact31, fact32, fact33, fact34, fact35, fact38, fact37, fact39, fact40, fact41, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact22) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact29) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact38) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact43, fact44⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact46, fact47, fact51, fact52, fact55, fact54, fact56, fact57, fact58, fact59, fact60, fact61, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact72, fact73, fact74, fact75, fact76, fact79, fact78, fact80, fact81, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact46) (dec_false fact47) (dec_false fact51) (dec_false fact52) (dec_false fact55) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact79) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact84, fact85⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact86, fact87, fact50, fact88, fact89, Shared03.fact355, Shared03.fact351, Shared03.fact350, fact19, fact90, fact49, Shared03.fact352, fact62, fact91, fact92, fact21, fact24, fact20, fact93, fact28, fact94, fact95, fact48, fact96, fact97, fact99, fact98, Shared03.fact349, Shared03.fact348, Shared03.fact346, Shared03.fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact86) (dec_false fact87) (dec_false fact50) (dec_false fact88) (dec_false fact89) (dec_true Shared03.fact355) (dec_true Shared03.fact351) (dec_true Shared03.fact350) (dec_false fact19) (dec_false fact90) (dec_false fact49) (dec_true Shared03.fact352) (dec_true fact62) (dec_false fact91) (dec_false fact92) (dec_false fact21) (dec_false fact24) (dec_false fact20) (dec_false fact93) (dec_true fact28) (dec_false fact94) (dec_false fact95) (dec_false fact48) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact98) (dec_false Shared03.fact349) (dec_false Shared03.fact348) (dec_false Shared03.fact346) (dec_false Shared03.fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared03.fact339, Shared03.fact343⟩, realises28⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact104, fact105, fact106, fact107, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact108, fact117, fact118, fact119, fact120, fact121, fact122, fact125, fact127, fact128, fact129, fact130, fact131, fact134, fact133, fact135, fact136, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact108) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact134) (dec_false fact133) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_true fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact139, fact140⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact161, fact162, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_false fact161) (dec_false fact162) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_true fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact180, fact181⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact199, fact200, fact201, fact202, fact203, fact195, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact198, fact213, fact214, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_true fact195) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact198) (dec_true fact213) (dec_true fact214) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact218, fact219⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact224, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact224) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact251, fact252⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact254, fact253, fact256, fact260, fact261, fact263, fact264, fact265, fact269, fact270, fact259, fact271, fact279, fact280, fact281, fact272, fact282, fact273, fact286, fact289, fact288, fact287, fact290, fact266, fact291, fact258, fact292, fact278, fact293, fact296, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact254) (dec_true fact253) (dec_true fact256) (dec_false fact260) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact269) (dec_false fact270) (dec_false fact259) (dec_false fact271) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact272) (dec_true fact282) (dec_true fact273) (dec_false fact286) (dec_false fact289) (dec_true fact288) (dec_true fact287) (dec_true fact290) (dec_false fact266) (dec_false fact291) (dec_false fact258) (dec_false fact292) (dec_false fact278) (dec_true fact293) (dec_true fact296) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact301, fact294⟩, realises94⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨Shared00.fact386, Shared00.fact401, Shared00.fact399, fact302, fact303, Shared00.fact408, Shared00.fact407, Shared00.fact409, Shared00.fact411, Shared00.fact403, Shared00.fact391, Shared00.fact402, Shared00.fact394, Shared00.fact387, fact304, Shared00.fact382, Shared00.fact398, Shared00.fact406, Shared00.fact400, Shared00.fact395, Shared00.fact396, Shared00.fact381, Shared00.fact388, Shared00.fact380, fact305, Shared00.fact397, Shared00.fact392, Shared00.fact390, Shared00.fact393, Shared00.fact389, Shared00.fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true Shared00.fact386) (dec_true Shared00.fact401) (dec_true Shared00.fact399) (dec_false fact302) (dec_false fact303) (dec_false Shared00.fact408) (dec_false Shared00.fact407) (dec_false Shared00.fact409) (dec_false Shared00.fact411) (dec_false Shared00.fact403) (dec_false Shared00.fact391) (dec_false Shared00.fact402) (dec_false Shared00.fact394) (dec_false Shared00.fact387) (dec_false fact304) (dec_true Shared00.fact382) (dec_true Shared00.fact398) (dec_true Shared00.fact406) (dec_false Shared00.fact400) (dec_false Shared00.fact395) (dec_true Shared00.fact396) (dec_true Shared00.fact381) (dec_true Shared00.fact388) (dec_true Shared00.fact380) (dec_false fact305) (dec_false Shared00.fact397) (dec_false Shared00.fact392) (dec_false Shared00.fact390) (dec_true Shared00.fact393) (dec_true Shared00.fact389) (dec_true Shared00.fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨Shared00.fact383, Shared00.fact405⟩, realises99⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared01.fact268, Shared01.fact293, Shared01.fact292, fact306, Shared01.fact276, Shared01.fact299, Shared01.fact294, Shared01.fact300, Shared01.fact302, Shared01.fact287, Shared01.fact288, Shared01.fact295, Shared01.fact270, Shared01.fact269, Shared01.fact267, Shared01.fact261, Shared01.fact291, Shared01.fact297, fact160, fact124, fact165, fact307, Shared01.fact280, fact309, Shared01.fact275, Shared01.fact290, Shared01.fact289, Shared01.fact284, Shared01.fact281, Shared01.fact283, Shared01.fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared01.fact268) (dec_true Shared01.fact293) (dec_true Shared01.fact292) (dec_false fact306) (dec_false Shared01.fact276) (dec_false Shared01.fact299) (dec_false Shared01.fact294) (dec_false Shared01.fact300) (dec_false Shared01.fact302) (dec_false Shared01.fact287) (dec_false Shared01.fact288) (dec_false Shared01.fact295) (dec_false Shared01.fact270) (dec_true Shared01.fact269) (dec_true Shared01.fact267) (dec_true Shared01.fact261) (dec_true Shared01.fact291) (dec_true Shared01.fact297) (dec_false fact160) (dec_false fact124) (dec_false fact165) (dec_false fact307) (dec_false Shared01.fact280) (dec_false fact309) (dec_true Shared01.fact275) (dec_false Shared01.fact290) (dec_false Shared01.fact289) (dec_false Shared01.fact284) (dec_true Shared01.fact281) (dec_true Shared01.fact283) (dec_true Shared01.fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared01.fact264, Shared01.fact296⟩, realises100⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact310, fact311, fact312, fact317, fact318, fact316, fact319, fact320, fact322, fact323, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact334, fact337, fact338, fact339, fact344, fact345, fact346, fact347, fact348, fact350, fact351, fact352, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact317) (dec_false fact318) (dec_false fact316) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact334) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact313, fact341⟩, realises110⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact359, fact360, fact361, fact362, fact367, fact366, fact369, fact371, fact373, fact374, fact375, fact377, fact379, fact380, fact381, fact383, fact385, fact387, fact388, fact390, fact392, fact393, fact399, fact400, fact401, fact403, fact405, fact407, fact409, fact411, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact367) (dec_false fact366) (dec_false fact369) (dec_false fact371) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact377) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_true fact385) (dec_true fact387) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact403) (dec_true fact405) (dec_true fact407) (dec_true fact409) (dec_true fact411) (dec_true fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact415, fact417⟩, realises163⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
