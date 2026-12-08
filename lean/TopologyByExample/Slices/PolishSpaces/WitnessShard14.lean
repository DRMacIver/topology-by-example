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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesExamples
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
private noncomputable abbrev sp4 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp5 := (unitInterval ⊕ unitInterval) ⊕ unitInterval
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp7 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp8 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp9 := (Circle) ⊕ (TopologyByExample.RSWSpace)
private theorem fact0 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared00.fact10 Shared00.fact158 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared00.fact9 Shared00.fact157 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared00.fact35 Shared00.fact180 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic49 _ _ _ Shared00.fact27 Shared00.fact165 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h13 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic48 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h16 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h17 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic48 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h20 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h21 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic48 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h24 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h25 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic48 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h28 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h29 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic48 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp4)) :=
  have _h32 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h36 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : BaireSpace Circle :=
  propLogic1 _ _ _ Shared00.fact20 Shared00.fact14 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact13 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h41 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h42 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ _ _ fact12 Shared00.fact16 Shared00.fact30 Shared00.fact186 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(ContractibleSpace (sp4)) :=
  propLogic48 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic51 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(CompactSpace (sp4)) :=
  have _h49 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic54 _ _ _ Shared00.fact152 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(LocallyCompactSpace (sp4)) :=
  have _h53 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h54 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared00.fact179 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(SigmaCompactSpace (sp4)) :=
  have _h57 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic54 _ _ _ Shared00.fact151 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ Shared00.fact36 Shared00.fact181 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic48 _ _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : T2Space (sp4) :=
  propLogic1 _ _ _ Shared00.fact15 Shared00.fact185 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic56 _ _ _ _ fact21 fact17 fact19 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h3 := h3))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact24 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared00.fact22 Shared00.fact162 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared00.fact6 Shared00.fact149 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : BaireSpace (sp4) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic25 _ _ _ _ _ fact0 fact24 fact26 fact22 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h81 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h82 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h85 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h86 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic57 _ _ _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h89 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h90 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ Shared00.fact42 Shared00.fact182 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h93 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h94 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared00.fact172 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h97 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h98 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared00.fact171 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h101 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h102 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared00.fact169 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h105 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h106 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared00.fact168 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared00.fact40 Shared00.fact160 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(PreconnectedSpace (sp0)) :=
  have _h111 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h112 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact38 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h115 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h116 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact39 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact112 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact37 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic48 _ _ _ Shared01.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact43 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic72 _ _ _ Shared01.fact131 Shared01.fact194 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact44 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact127 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact134 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact136 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact133 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(DiscreteTopology (sp0)) :=
  propLogic48 _ _ _ Shared01.fact117 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact128 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact51 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact52 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ Shared01.fact179 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact53 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact52 Shared01.fact192 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact54 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ Shared01.fact185 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact55 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic242 _ _ _ _ _ fact53 Shared01.fact192 Shared01.fact190 fact54 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(CompactSpace (sp0)) :=
  propLogic54 _ _ _ fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic168 _ _ _ _ Shared01.fact192 Shared01.fact190 fact54 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact58 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic54 _ _ _ fact55 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact126 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic80 _ _ _ fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h169 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h170 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic77 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact108 Shared01.fact190 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h175 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h176 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic225 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact110 Shared01.fact182 Shared01.fact108 Shared01.fact190 Shared01.fact113 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic51 _ _ _ Shared01.fact130 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact70 : SecondCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared01.fact109 Shared01.fact183 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic48 _ _ _ Shared01.fact118 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h187 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h182 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact70 fact71 h187
  exact h182
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic54 _ _ _ Shared01.fact188 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact74 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic54 _ _ _ Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic54 _ _ _ Shared01.fact185 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic54 _ _ _ Shared01.fact184 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic72 _ _ _ Shared01.fact105 Shared01.fact178 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic72 _ _ _ Shared01.fact110 Shared01.fact182 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : ¬(PreconnectedSpace (sp9)) :=
  have _h201 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h202 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h205 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h206 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact82 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact83 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic47 _ _ _ Shared01.fact190 fact82 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic54 _ _ _ fact83 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic14 _ _ fact79 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact86 : T1Space (sp9) :=
  propLogic72 _ _ _ Shared00.fact16 Shared01.fact193 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic28 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact89 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact90 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(DiscreteTopology (sp9)) :=
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic2 _ _ Shared01.fact190 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
private theorem fact96 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic72 _ _ _ Shared00.fact17 fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(ContractibleSpace (sp9)) :=
  propLogic14 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact99 : ¬(CompactSpace (sp9)) :=
  propLogic54 _ _ _ fact56 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic54 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic54 _ _ _ fact55 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic48 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic80 _ _ _ fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact104 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h253 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h254 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic77 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared01.fact190 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic14 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h259 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h260 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact40 Shared01.fact182 Shared00.fact10 Shared01.fact190 fact81 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic14 _ _ fact105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic51 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact109 : SecondCountableTopology (sp9) :=
  propLogic72 _ _ _ Shared00.fact22 Shared01.fact183 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h271 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h266 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact109 fact110 h271
  exact h266
private theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact188 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact113 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact185 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic54 _ _ _ Shared01.fact184 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic72 _ _ _ Shared00.fact6 Shared01.fact178 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic72 _ _ _ Shared00.fact40 Shared01.fact182 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic37 _ _ _ Shared01.fact190 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact118 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ _ Shared01.fact179 fact54 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact119 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic23 _ _ fact63 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic11 _ _ _ fact63 fact82 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact126 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic14 _ _ fact127 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
private theorem fact130 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic7 _ _ Shared01.fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h309 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * - 
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h306 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared01.fact183 fact130 h309
  exact h306
private theorem fact132 : ¬(PreconnectedSpace (sp2)) :=
  have h312 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h312
  have h314 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h314
  have h313 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h314
    exact (inferInstance))
  let : Nonempty ℕ := h313
  have _h311 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h315 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h319 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h319
  have h321 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h321
  have h320 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h321
    exact (inferInstance))
  let : Nonempty ℕ := h320
  have _h318 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h322 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact134 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact46 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact135 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h328 : Nonempty (ℕ → Bool) := inferInstance
  have h330 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h330
  have _h329 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h330
    exact (inferInstance))
  propLogic59 _ _ _ fact134 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact136 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact135 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact137 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact132 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic54 _ _ _ Shared01.fact146 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact139 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact174 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact141 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact172 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact142 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact175 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact177 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h351 : Nonempty (ℕ → Bool) := inferInstance
  have h353 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h353
  have _h352 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h353
    exact (inferInstance))
  propLogic59 _ _ _ fact144 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact146 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic48 _ _ _ fact145 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact147 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact148 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h361 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h361
  have _h360 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h361
    exact (inferInstance))
  propLogic50 _ _ fact147 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact149 : ¬(DiscreteTopology (sp2)) :=
  propLogic48 _ _ _ fact148 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact152 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact153 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h372 : Nonempty (ℕ → Bool) := inferInstance
  have h374 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h374
  have _h373 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h374
    exact (inferInstance))
  propLogic60 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact154 : ¬(CompactSpace (sp2)) :=
  propLogic48 _ _ _ fact153 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact155 : RegularSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact156 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact157 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact155 fact156 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact158 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact157 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact159 : LocallyCompactSpace (sp2) :=
  propLogic72 _ _ _ fact158 Shared01.fact169 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact160 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact161 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact160 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact162 : SigmaCompactSpace (sp2) :=
  propLogic72 _ _ _ fact161 Shared01.fact166 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact163 : T2Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact164 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact165 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact166 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact167 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact163 fact165 fact160 fact166 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact168 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic65 _ _ _ fact167 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact169 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic48 _ _ _ fact168 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact170 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact170 fact147 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact172 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic59 _ _ _ fact171 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact173 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic15 _ _ _ _ Shared01.fact144 Shared01.fact150 Shared01.fact156 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact174 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic55 _ _ _ fact172 fact173 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact176 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact175 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h421 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h421
  have h423 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h423
  have h422 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h423
    exact (inferInstance))
  let : Nonempty ℕ := h422
  have _h420 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h424 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ fact176 Shared01.fact144 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact179 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact180 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact179 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact181 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have h434 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h434
  have h436 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h436
  have h435 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h436
    exact (inferInstance))
  let : Nonempty ℕ := h435
  have _h433 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h437 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ fact180 Shared01.fact154 fact176 Shared01.fact144 Shared01.fact157 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact182 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact183 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact75 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact184 : SecondCountableTopology (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ _ _ fact183 fact164 fact184 fact147 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h449 : Nonempty (ℕ → Bool) := inferInstance
  have h451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h451
  have _h450 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h451
    exact (inferInstance))
  propLogic68 _ _ _ fact185 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact187 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic51 _ _ _ fact186 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact188 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact184 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact189 : SecondCountableTopology (sp2) :=
  propLogic72 _ _ _ fact188 Shared01.fact153 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact190 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic54 _ _ _ Shared01.fact165 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h461 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h454 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact189 fact190 h461
  exact h454
private theorem fact192 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic54 _ _ _ Shared01.fact161 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : CompactSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact194 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic69 _ _ _ _ _ fact193 Shared02.fact61 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact195 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact183 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact196 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact197 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact198 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact197 Shared01.fact158 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact199 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact200 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact200 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact202 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact201 Shared01.fact160 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact203 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h486 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h485 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact203 h486
    exact h485
private theorem fact205 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h488 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h488
  have _h487 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h488
    exact (inferInstance))
  propLogic70 _ _ _ Shared02.fact36 fact204 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact206 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact188 fact205 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact207 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact206 Shared01.fact176 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact164 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic72 _ _ _ fact208 Shared01.fact140 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact210 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic72 _ _ _ fact180 Shared01.fact154 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ Shared03.fact46 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact212 : ¬(PreconnectedSpace (sp6)) :=
  have _h501 : Nonempty (ℕ → Bool) := inferInstance
  have _h502 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ fact211 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact213 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ Shared03.fact47 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact214 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h507 : Nonempty (ℕ → Bool) := inferInstance
  have _h508 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ fact213 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h511 : Nonempty (ℕ → Bool) := inferInstance
  have _h512 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ fact134 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic98 _ _ _ fact216 Shared01.fact156 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact218 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact219 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h521 : Nonempty (ℕ → Bool) := inferInstance
  have _h522 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic60 _ _ _ Shared01.fact174 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h525 : Nonempty (ℕ → Bool) := inferInstance
  have _h526 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic60 _ _ _ Shared01.fact172 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h529 : Nonempty (ℕ → Bool) := inferInstance
  have _h530 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic60 _ _ _ Shared01.fact175 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h533 : Nonempty (ℕ → Bool) := inferInstance
  have _h534 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic60 _ _ _ Shared01.fact177 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h537 : Nonempty (ℕ → Bool) := inferInstance
  have _h538 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ fact144 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact224 : ¬(DiscreteTopology (sp6)) :=
  have _h541 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic50 _ _ fact147 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact225 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h544 : Nonempty (ℕ → Bool) := inferInstance
  have _h545 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic104 _ _ _ Shared01.fact173 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : T1Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact227 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h550 : Nonempty (ℕ → Bool) := inferInstance
  have _h551 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic103 _ _ _ _ _ _ _ _ _ _ _ _ _ fact165 fact226 fact171 Shared01.fact172 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic14 _ _ fact213 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact229 : ¬(ContractibleSpace (sp6)) :=
  propLogic59 _ _ _ fact228 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic86 _ _ _ _ Shared03.fact55 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact231 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic68 _ _ _ fact230 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact232 : CompactSpace (sp6) :=
  propLogic21 _ _ _ fact193 Shared01.fact137 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : LocallyCompactSpace (sp6) :=
  propLogic21 _ _ _ fact157 Shared01.fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact234 : SigmaCompactSpace (sp6) :=
  propLogic21 _ _ _ fact160 Shared01.fact166 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact235 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ Shared01.fact151 Shared01.fact159 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic16 _ _ _ _ _ Shared01.fact149 fact235 Shared01.fact166 Shared01.fact145 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact237 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic65 _ _ _ fact167 fact236 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic59 _ _ _ fact171 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic19 _ _ _ Shared01.fact148 Shared01.fact156 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact240 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h578 : Nonempty (ℕ → Bool) := inferInstance
  have _h579 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ _ fact175 Shared01.fact144 fact239 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact240 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact242 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h584 : Nonempty (ℕ → Bool) := inferInstance
  have _h585 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic130 _ _ _ _ _ _ _ _ _ _ _ _ fact175 fact179 Shared01.fact144 Shared01.fact153 fact239 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact241 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h590 : Nonempty (ℕ → Bool) := inferInstance
  have _h591 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ fact185 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h594 : Nonempty (ℕ → Bool) := inferInstance
  have _h595 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic136 _ _ _ _ _ Shared01.fact137 Shared01.fact168 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h598 : Nonempty (ℕ → Bool) := inferInstance
  have _h599 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic104 _ _ _ Shared01.fact165 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h602 : Nonempty (ℕ → Bool) := inferInstance
  have _h603 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic104 _ _ _ Shared01.fact161 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic133 _ _ _ _ _ _ _ _ fact193 fact183 Shared01.fact137 Shared01.fact158 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic21 _ _ _ fact200 Shared01.fact160 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : SecondCountableTopology (sp6) :=
  propLogic21 _ _ _ fact184 Shared01.fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact42 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact252 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact253 : PerfectlyNormalSpace (sp6) :=
  propLogic134 _ _ _ _ _ _ _ _ fact193 fact163 fact252 Shared01.fact137 Shared01.fact149 Shared01.fact141 fact184 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : CompletelyNormalSpace (sp6) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp6)))
private theorem fact255 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic12 _ _ _ _ fact250 fact254 fact249 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact256 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic21 _ _ _ fact164 Shared01.fact140 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic21 _ _ _ fact179 Shared01.fact154 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : ¬(PreconnectedSpace (sp7)) :=
  have h627 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h627
  have _h626 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h627
    exact (inferInstance))
  have _h628 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic48 _ _ _ Shared03.fact46 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact259 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h632 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h632
  have _h631 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h632
    exact (inferInstance))
  have _h633 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic48 _ _ _ Shared03.fact47 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : LocallyConnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact62 Shared01.fact170 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact261 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic49 _ _ _ Shared03.fact45 Shared01.fact156 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact261 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have h643 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h643
  have _h642 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h643
    exact (inferInstance))
  have _h644 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic54 _ _ _ Shared01.fact174 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have h648 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h648
  have _h647 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h648
    exact (inferInstance))
  have _h649 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic54 _ _ _ Shared01.fact172 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp7)) :=
  have h653 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h653
  have _h652 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h653
    exact (inferInstance))
  have _h654 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic54 _ _ _ Shared01.fact175 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h658 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h658
  have _h657 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h658
    exact (inferInstance))
  have _h659 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic54 _ _ _ Shared01.fact177 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have h663 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h663
  have _h662 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h663
    exact (inferInstance))
  have _h664 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic54 _ _ _ Shared01.fact163 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(DiscreteTopology (sp7)) :=
  have h668 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h668
  have _h667 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h668
    exact (inferInstance))
  propLogic50 _ _ Shared01.fact164 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have h672 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h672
  have _h671 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h672
    exact (inferInstance))
  have _h673 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic53 _ _ _ Shared01.fact173 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact270 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact70 Shared01.fact166 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact66 Shared01.fact159 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact272 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared03.fact73 Shared01.fact150 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have h684 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h684
  have _h683 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h684
    exact (inferInstance))
  have _h685 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic53 _ _ _ Shared01.fact161 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact274 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic32 _ _ _ _ _ fact270 fact271 fact272 fact273 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact275 : ¬(ContractibleSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact48 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic51 _ _ _ Shared03.fact55 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : CompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact41 Shared01.fact137 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact61 Shared01.fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact279 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic55 _ _ _ Shared03.fact63 fact236 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact280 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic54 _ _ _ fact173 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact281 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h702 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h702
  have _h701 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h702
    exact (inferInstance))
  have _h703 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic210 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared01.fact144 fact239 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact282 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact281 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h709 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h709
  have _h708 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h709
    exact (inferInstance))
  have _h710 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared03.fact69 Shared01.fact144 Shared01.fact153 fact239 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact282 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact285 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have h716 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h716
  have _h715 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h716
    exact (inferInstance))
  have _h717 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic51 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact286 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have _h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  have _h722 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic212 _ _ _ _ _ Shared01.fact137 Shared01.fact168 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact287 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have h726 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h726
  have _h725 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h726
    exact (inferInstance))
  have _h727 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic53 _ _ _ Shared01.fact165 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact288 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic228 _ _ _ _ _ _ _ _ Shared03.fact37 Shared01.fact158 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact289 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact52 Shared01.fact160 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact290 : SecondCountableTopology (sp7) :=
  propLogic1 _ _ _ Shared03.fact68 Shared01.fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact291 : CompletelyNormalSpace (sp7) :=
  have h738 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h738
  have _h737 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h738
    exact (inferInstance))
  propLogic70 _ _ _ Shared03.fact37 Shared01.fact142 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact292 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic12 _ _ _ _ fact290 fact291 fact289 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact293 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact38 Shared01.fact140 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact294 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared03.fact69 Shared01.fact154 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact295 : ¬(PreconnectedSpace (sp8)) :=
  have h747 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h747
  have _h746 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h747
    exact (inferInstance))
  have _h748 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact296 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have h752 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h752
  have _h751 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h752
    exact (inferInstance))
  have _h753 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact297 : LocallyConnectedSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact62 Shared01.fact170 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact298 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic14 _ _ fact295 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact299 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic54 _ _ _ Shared01.fact146 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact300 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact299 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact301 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact174 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact302 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact172 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact303 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact175 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact177 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact163 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact306 : ¬(DiscreteTopology (sp8)) :=
  propLogic54 _ _ _ Shared01.fact164 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact307 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact308 : ¬(ContractibleSpace (sp8)) :=
  propLogic14 _ _ fact296 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact309 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact310 : CompactSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact41 Shared01.fact137 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact311 : LocallyCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact61 Shared01.fact169 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact312 : SigmaCompactSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact70 Shared01.fact166 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic48 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact314 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic126 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact315 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have h793 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h793
  have _h792 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h793
    exact (inferInstance))
  have _h794 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared01.fact144 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact316 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact315 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have h800 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h800
  have _h799 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h800
    exact (inferInstance))
  have _h801 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact69 Shared01.fact154 Shared03.fact64 Shared01.fact144 Shared01.fact157 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact316 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact319 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact320 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic83 _ _ _ _ _ Shared03.fact41 Shared01.fact137 Shared01.fact168 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact321 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic54 _ _ _ Shared01.fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact322 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic54 _ _ _ Shared01.fact161 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact323 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact54 Shared01.fact158 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact324 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact52 Shared01.fact160 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact325 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact77 Shared01.fact176 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact326 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact38 Shared01.fact140 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact327 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic72 _ _ _ Shared03.fact69 Shared01.fact154 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact328 : TopologyByExample.PathPreconnectedSpace (sp3) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact329 : PreconnectedSpace (sp3) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact330 : TopologyByExample.LocallyArcConnectedSpace (sp3) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact331 : LocallyPathConnectedSpace (sp3) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp3)))
private theorem fact332 : LocallyConnectedSpace (sp3) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact333 : CompactSpace (sp3) := TopologyByExample.Sphere.compactSpace
private theorem fact334 : ¬(Finite (sp3)) := TopologyByExample.Sphere.not_finite
private theorem fact335 : ¬(DiscreteTopology (sp3)) :=
  propLogic6 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (sp3)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic37 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp3)))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact336 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic11 _ _ _ fact331 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp3)))
private theorem fact339 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic17 _ _ _ fact329 fact335 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact340 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp3)))
private theorem fact341 : TopologicalSpace.MetrizableSpace (sp3) := TopologyByExample.Sphere.metrizableSpace
private theorem fact342 : T2Space (sp3) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact343 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact344 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic13 _ _ _ _ _ fact333 fact342 fact341 fact343 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp3)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic10 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp3)))
private theorem fact346 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic14 _ _ fact338 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact347 : SigmaCompactSpace (sp3) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp3)))
private theorem fact348 : RegularSpace (sp3) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp3)))
private theorem fact349 : T1Space (sp3) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp3)))
private theorem fact350 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact351 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic32 _ _ _ _ _ fact347 fact348 fact349 fact350 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact352 : ¬(ContractibleSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact353 : ¬(TopologyByExample.FixedPointProperty (sp3)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact354 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact355 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact348 fact354 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact356 : CountablyCompactSpace (sp3) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp3)))
private theorem fact357 : BaireSpace (sp3) :=
  propLogic1 _ _ _ fact356 fact348 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp3)))
private theorem fact358 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact359 : ¬(Subsingleton (sp3)) :=
  have _h867 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  propLogic7 _ _ fact358 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact360 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic29 _ _ _ _ _ fact342 fact357 fact347 fact359 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
private theorem fact361 : TopologyByExample.BihomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact362 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact363 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic9 _ _ _ fact362 fact335 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp3)))
private theorem fact364 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp3)))
private theorem fact367 : TopologyByExample.FiniteDimensionalSpace (sp3) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact368 : TopologyByExample.SigmaLocallyFiniteBase (sp3) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (sp3)))
private theorem fact369 : SecondCountableTopology (sp3) :=
  propLogic4 _ _ _ fact356 fact368 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (sp3)))
private theorem fact370 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic5 _ _ _ _ fact367 fact369 fact348 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp3)))
private theorem fact371 : PerfectlyNormalSpace (sp3) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact372 : CompletelyNormalSpace (sp3) :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic12 _ _ _ _ fact369 fact372 fact370 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic1 _ _ _ fact341 fact354 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp3)))
private theorem fact375 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp3)))
private theorem fact376 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic179 _ _ _ Shared01.fact149 Shared01.fact173 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact377 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic14 _ _ fact239 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact378 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic19 _ _ _ Shared01.fact143 Shared01.fact156 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact379 : ¬(PreconnectedSpace (sp1)) :=
  have _h899 : Nonempty (ℕ → Bool) := inferInstance
  have h902 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h902
  have h901 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h901
  have _h900 : Nonempty (sp5) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact380 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h905 : Nonempty (ℕ → Bool) := inferInstance
  have h908 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h908
  have h907 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h907
  have _h906 : Nonempty (sp5) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact381 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic118 _ _ _ fact134 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact382 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact379 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact383 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact169 Shared02.fact169 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact384 : T1Space (sp5) :=
  propLogic63 _ _ _ fact383 Shared02.fact169 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact385 : T1Space (sp1) :=
  propLogic117 _ _ _ fact226 fact384 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact386 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact187 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ fact386 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact388 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic120 _ _ _ fact387 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact389 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic28 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact390 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact186 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact391 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ fact390 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact392 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic120 _ _ _ fact391 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact393 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact188 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact394 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic59 _ _ _ fact393 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact395 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic120 _ _ _ fact394 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact396 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact190 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic59 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic120 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact399 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic118 _ _ _ fact144 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact400 : ¬(DiscreteTopology (sp1)) :=
  propLogic118 _ _ _ fact147 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact401 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact179 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact402 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic59 _ _ _ fact401 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact403 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic120 _ _ _ fact402 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact404 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact405 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact167 Shared02.fact167 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact406 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic63 _ _ _ fact405 Shared02.fact167 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact407 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic117 _ _ _ fact404 fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact408 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact380 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact409 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact410 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact148 Shared02.fact148 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact411 : CompactSpace (sp5) :=
  propLogic63 _ _ _ fact410 Shared02.fact148 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact412 : CompactSpace (sp1) :=
  propLogic117 _ _ _ fact193 fact411 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact413 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact173 Shared02.fact173 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact414 : LocallyCompactSpace (sp5) :=
  propLogic63 _ _ _ fact413 Shared02.fact173 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact415 : LocallyCompactSpace (sp1) :=
  propLogic117 _ _ _ fact157 fact414 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact416 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact176 Shared02.fact176 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact417 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ fact416 Shared02.fact176 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact418 : SigmaCompactSpace (sp1) :=
  propLogic117 _ _ _ fact160 fact417 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact419 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic118 _ _ _ fact167 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact420 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic201 _ _ Shared02.fact171 Shared02.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact421 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic65 _ _ _ fact420 Shared02.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact422 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic162 _ _ _ fact171 fact421 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact423 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact175 Shared02.fact175 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact424 : LocallyConnectedSpace (sp5) :=
  propLogic63 _ _ _ fact423 Shared02.fact175 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h999 : Nonempty (ℕ → Bool) := inferInstance
  have h1002 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h1002
  have h1001 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h1001
  have _h1000 : Nonempty (sp5) := inferInstance
  propLogic97 _ _ _ fact134 fact424 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact427 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact161 Shared02.fact161 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact428 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic63 _ _ _ fact427 Shared02.fact161 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact429 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic117 _ _ _ fact199 fact428 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact430 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic18 _ _ _ _ fact412 fact429 fact392 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (sp1)))
private theorem fact431 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact432 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic150 _ _ _ fact185 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1021 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1020 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic243 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared02.fact148 Shared02.fact148 Shared02.fact155 Shared02.fact155 h1021
    exact h1020
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1022 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1019 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic174 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact410 Shared02.fact148 fact433 Shared02.fact155 h1022
    exact h1019
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1023 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp5
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h1018 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic138 (CompactSpace (sp5)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact193 fact411 fact203 fact434 h1023
    exact h1018
private theorem fact436 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact437 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact163 Shared02.fact163 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact438 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic63 _ _ _ fact437 Shared02.fact163 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact439 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic117 _ _ _ fact436 fact438 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact440 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact441 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact166 Shared02.fact166 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact442 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact441 Shared02.fact166 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact443 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic117 _ _ _ fact440 fact442 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact444 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact162 Shared02.fact162 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact445 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact444 Shared02.fact162 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact446 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic117 _ _ _ fact200 fact445 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact447 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact184 fact204 fact200 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact189 Shared02.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact449 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact448 Shared02.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact450 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic117 _ _ _ fact447 fact449 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact451 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact154 Shared02.fact154 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact452 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ fact451 Shared02.fact154 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic117 _ _ _ fact164 fact452 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact454 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic197 _ _ Shared02.fact184 Shared02.fact184 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ fact454 Shared02.fact184 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact456 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic117 _ _ _ fact179 fact455 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact457 : ¬(PreconnectedSpace (sp5)) :=
  have h1068 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h1068
  have _h1067 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h1069 : Nonempty unitInterval := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact458 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h1073 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h1073
  have _h1072 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h1074 : Nonempty unitInterval := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact457 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic28 _ _ _ fact384 fact387 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact461 : ¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact181 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact462 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic59 _ _ _ fact461 («conditional_rule.sum-scattered» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact463 : ¬(DiscreteTopology (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact164 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact464 : ¬(DiscreteTopology (sp5)) :=
  propLogic59 _ _ _ fact463 («conditional_rule.sum-discrete» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact465 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact458 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact466 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact467 : ¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval)) :=
  propLogic199 _ _ Shared02.fact177 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact468 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic59 _ _ _ fact467 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact469 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic244 _ _ _ _ fact428 fact391 fact411 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-not-compact» (X := (sp5)) (h3 := h3))
private theorem fact470 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact469 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact471 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := TopologyByExample.PolishSpaces.threeClosedIntervals_not_cdh
private theorem fact472 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact470 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact473 : ¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval)) :=
  propLogic207 _ _ Shared02.fact180 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact474 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic68 _ _ _ fact473 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
-- 1110000000000000000000000000000: product(circle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (PreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.RigidRealPower)), @OrderTopology ((Circle) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact22, fact23, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((Circle) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (7 : Nat).testBit i.val) :=
  Core.mk_realises 7 (dec_true fact0) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact23) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact25, fact36⟩, realises4⟩
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact37, fact38, fact39, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact41, fact50, fact51, fact57, fact60, fact61, fact62, fact64, fact65, fact66, fact67, fact68, fact69, fact72, fact71, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact41) (dec_false fact50) (dec_false fact51) (dec_false fact57) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact71) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact77, fact78⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact79, fact80, fact84, fact85, fact88, fact87, fact89, fact90, fact91, fact92, fact93, fact94, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact110, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact79) (dec_false fact80) (dec_false fact84) (dec_false fact85) (dec_false fact88) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact116, fact117⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact118, fact119, fact83, fact120, fact121, Shared01.fact194, Shared01.fact190, Shared01.fact189, fact54, fact122, fact82, Shared01.fact191, fact95, fact123, fact124, fact56, fact59, fact55, fact125, fact63, fact126, fact127, fact81, fact128, fact129, fact131, fact130, Shared01.fact188, Shared01.fact187, Shared01.fact185, Shared01.fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact118) (dec_false fact119) (dec_false fact83) (dec_false fact120) (dec_false fact121) (dec_true Shared01.fact194) (dec_true Shared01.fact190) (dec_true Shared01.fact189) (dec_false fact54) (dec_false fact122) (dec_false fact82) (dec_true Shared01.fact191) (dec_true fact95) (dec_false fact123) (dec_false fact124) (dec_false fact56) (dec_false fact59) (dec_false fact55) (dec_false fact125) (dec_true fact63) (dec_false fact126) (dec_false fact127) (dec_false fact81) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact130) (dec_false Shared01.fact188) (dec_false Shared01.fact187) (dec_false Shared01.fact185) (dec_false Shared01.fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared01.fact178, Shared01.fact182⟩, realises28⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact132, fact133, fact136, fact137, fact139, fact140, fact141, fact142, fact143, fact146, fact149, fact150, fact138, fact151, fact152, fact154, fact159, fact162, fact169, fact174, fact177, fact178, fact181, fact182, fact187, fact191, fact190, fact192, fact198, fact202, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact149) (dec_false fact150) (dec_false fact138) (dec_false fact151) (dec_false fact152) (dec_false fact154) (dec_true fact159) (dec_true fact162) (dec_false fact169) (dec_false fact174) (dec_false fact177) (dec_false fact178) (dec_false fact181) (dec_false fact182) (dec_false fact187) (dec_false fact191) (dec_false fact190) (dec_false fact192) (dec_true fact198) (dec_true fact202) (dec_true fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact209, fact210⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact212, fact214, fact215, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact227, fact229, fact231, fact232, fact233, fact234, fact237, fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_true fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact256, fact257⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact274, fact275, fact276, fact277, fact278, fact270, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact273, fact288, fact289, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact270) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact273) (dec_true fact288) (dec_true fact289) (dec_true fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact293, fact294⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact295, fact296, fact297, fact298, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact299, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact299) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact326, fact327⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact329, fact328, fact332, fact336, fact337, fact338, fact339, fact340, fact344, fact345, fact335, fact346, fact351, fact352, fact353, fact333, fact355, fact347, fact360, fact363, fact362, fact361, fact364, fact358, fact365, fact343, fact366, fact350, fact367, fact370, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact329) (dec_true fact328) (dec_true fact332) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact344) (dec_false fact345) (dec_false fact335) (dec_false fact346) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact333) (dec_true fact355) (dec_true fact347) (dec_false fact360) (dec_false fact363) (dec_true fact362) (dec_true fact361) (dec_true fact364) (dec_false fact358) (dec_false fact365) (dec_false fact343) (dec_false fact366) (dec_false fact350) (dec_true fact367) (dec_true fact370) (dec_true fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact374, fact375⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared01.fact144, Shared01.fact171, Shared01.fact170, fact376, Shared01.fact155, Shared01.fact174, Shared01.fact172, Shared01.fact175, Shared01.fact177, Shared01.fact163, Shared01.fact164, Shared01.fact173, Shared01.fact146, Shared01.fact145, Shared01.fact143, Shared01.fact137, Shared01.fact169, Shared01.fact166, fact236, fact173, fact239, fact377, Shared01.fact157, fact378, Shared01.fact148, Shared01.fact168, Shared01.fact165, Shared01.fact161, Shared01.fact158, Shared01.fact160, Shared01.fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared01.fact144) (dec_true Shared01.fact171) (dec_true Shared01.fact170) (dec_false fact376) (dec_false Shared01.fact155) (dec_false Shared01.fact174) (dec_false Shared01.fact172) (dec_false Shared01.fact175) (dec_false Shared01.fact177) (dec_false Shared01.fact163) (dec_false Shared01.fact164) (dec_false Shared01.fact173) (dec_false Shared01.fact146) (dec_true Shared01.fact145) (dec_true Shared01.fact143) (dec_true Shared01.fact137) (dec_true Shared01.fact169) (dec_true Shared01.fact166) (dec_false fact236) (dec_false fact173) (dec_false fact239) (dec_false fact377) (dec_false Shared01.fact157) (dec_false fact378) (dec_true Shared01.fact148) (dec_false Shared01.fact168) (dec_false Shared01.fact165) (dec_false Shared01.fact161) (dec_true Shared01.fact158) (dec_true Shared01.fact160) (dec_true Shared01.fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared01.fact140, Shared01.fact154⟩, realises100⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact379, fact380, fact381, fact382, fact389, fact388, fact392, fact395, fact398, fact399, fact400, fact403, fact407, fact408, fact409, fact412, fact415, fact418, fact419, fact422, fact425, fact426, fact430, fact431, fact432, fact435, fact429, fact439, fact443, fact446, fact450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact389) (dec_false fact388) (dec_false fact392) (dec_false fact395) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact403) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_true fact412) (dec_true fact415) (dec_true fact418) (dec_false fact419) (dec_false fact422) (dec_false fact425) (dec_false fact426) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact435) (dec_true fact429) (dec_true fact439) (dec_true fact443) (dec_true fact446) (dec_true fact450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact453, fact456⟩, realises163⟩
-- 0010000000001001110000000111111: three-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(DiscreteTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(ContractibleSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) := ⟨fact457, fact458, fact424, fact459, fact460, fact387, fact391, fact394, fact397, fact462, fact464, fact402, fact406, fact465, fact466, fact411, fact414, fact417, fact468, fact421, fact469, fact470, fact471, fact472, fact474, fact434, fact428, fact438, fact442, fact445, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((unitInterval ⊕ unitInterval) ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact457) (dec_false fact458) (dec_true fact424) (dec_false fact459) (dec_false fact460) (dec_false fact387) (dec_false fact391) (dec_false fact394) (dec_false fact397) (dec_false fact462) (dec_false fact464) (dec_false fact402) (dec_true fact406) (dec_false fact465) (dec_false fact466) (dec_true fact411) (dec_true fact414) (dec_true fact417) (dec_false fact468) (dec_false fact421) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact474) (dec_true fact434) (dec_true fact428) (dec_true fact438) (dec_true fact442) (dec_true fact445) (dec_true fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨((unitInterval ⊕ unitInterval) ⊕ unitInterval), inferInstance, ⟨fact452, fact455⟩, realises164⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
