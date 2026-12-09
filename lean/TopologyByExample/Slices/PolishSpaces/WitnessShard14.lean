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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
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
  propLogic13 _ _ _ Shared00.fact77 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared00.fact76 Shared02.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared00.fact103 Shared02.fact345 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact96 Shared02.fact332 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h13 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h16 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h17 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h20 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h21 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h24 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h25 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h28 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h29 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared00.fact107 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp4)) :=
  have _h32 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic80 _ _ Shared02.fact414 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h36 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared00.fact105 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : BaireSpace Circle :=
  propLogic13 _ _ _ Shared02.fact397 Shared02.fact391 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact13 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h41 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h42 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ fact12 Shared02.fact393 Shared02.fact415 Shared02.fact351 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(ContractibleSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact78 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic111 _ _ _ Shared00.fact97 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(CompactSpace (sp4)) :=
  have _h49 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact319 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(LocallyCompactSpace (sp4)) :=
  have _h53 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h54 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact344 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(SigmaCompactSpace (sp4)) :=
  have _h57 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact318 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared00.fact104 Shared02.fact346 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic68 _ _ _ Shared02.fact415 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h66 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h67 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact353 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic114 _ _ _ fact21 fact19 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact24 : SecondCountableTopology (sp4) :=
  propLogic13 _ _ _ Shared02.fact399 Shared02.fact334 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic13 _ _ _ Shared02.fact385 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : BaireSpace (sp4) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic76 _ _ _ _ _ fact0 fact24 fact26 fact22 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h83 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h84 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared00.fact106 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h87 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h88 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic115 _ _ _ _ _ Shared02.fact383 Shared02.fact413 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h91 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h92 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic110 _ _ _ Shared00.fact110 Shared02.fact347 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h95 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h96 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact339 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h100 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact338 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h103 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h104 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact336 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h107 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h108 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact335 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic13 _ _ _ Shared02.fact421 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(PreconnectedSpace (sp0)) :=
  have _h113 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h114 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact38 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h117 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h118 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact39 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic68 _ _ _ Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact43 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact262 Shared03.fact363 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact44 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact258 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(DiscreteTopology (sp0)) :=
  propLogic68 _ _ _ Shared03.fact248 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact51 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact52 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ Shared03.fact348 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact53 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact52 Shared03.fact361 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact54 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared03.fact354 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact55 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic248 _ _ _ _ _ fact53 Shared03.fact361 Shared03.fact359 fact54 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(CompactSpace (sp0)) :=
  propLogic66 _ _ _ fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic181 _ _ _ _ Shared03.fact361 Shared03.fact359 fact54 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic66 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic66 _ _ _ fact55 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic69 _ _ _ fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h171 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h172 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact239 Shared03.fact359 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h177 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h178 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic230 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact351 Shared03.fact239 Shared03.fact359 Shared03.fact244 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic111 _ _ _ Shared03.fact261 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact70 : SecondCountableTopology (sp0) :=
  propLogic67 _ _ _ Shared03.fact240 Shared03.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic68 _ _ _ Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h189 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h184 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact70 fact71 h189
  exact h184
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact357 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact74 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact356 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact354 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact236 Shared03.fact347 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact241 Shared03.fact351 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : ¬(PreconnectedSpace (sp9)) :=
  have _h203 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h204 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h207 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h208 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact82 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact83 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic48 _ _ _ Shared03.fact359 fact82 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic66 _ _ _ fact83 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact86 : T1Space (sp9) :=
  propLogic67 _ _ _ Shared02.fact393 Shared03.fact362 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact110 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact89 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact109 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact90 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact111 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact107 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(DiscreteTopology (sp9)) :=
  propLogic68 _ _ _ Shared02.fact414 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact105 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic0 _ _ Shared03.fact359 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
private theorem fact96 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic67 _ _ _ Shared02.fact394 fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact99 : ¬(CompactSpace (sp9)) :=
  propLogic66 _ _ _ fact56 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic66 _ _ _ fact59 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic66 _ _ _ fact55 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared00.fact104 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic69 _ _ _ fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact104 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h255 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h256 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared03.fact359 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h261 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h262 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic200 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact421 Shared03.fact351 Shared00.fact77 Shared03.fact359 fact81 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic111 _ _ _ Shared00.fact106 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact109 : SecondCountableTopology (sp9) :=
  propLogic67 _ _ _ Shared02.fact399 Shared03.fact352 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic68 _ _ _ Shared02.fact404 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h273 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h268 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact109 fact110 h273
  exact h268
private theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic66 _ _ _ Shared03.fact357 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact113 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic66 _ _ _ Shared03.fact356 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic66 _ _ _ Shared03.fact354 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic66 _ _ _ Shared03.fact353 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic67 _ _ _ Shared02.fact385 Shared03.fact347 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic67 _ _ _ Shared02.fact421 Shared03.fact351 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic26 _ _ _ Shared03.fact359 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic53 _ _ _ Shared03.fact348 fact54 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic70 _ _ fact63 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic24 _ _ _ fact63 fact82 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
private theorem fact130 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared03.fact354 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h311 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * - 
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h308 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared03.fact352 fact130 h311
  exact h308
private theorem fact132 : ¬(PreconnectedSpace (sp2)) :=
  have h314 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h314
  have h316 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h316
  have h315 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h316
    exact (inferInstance))
  let : Nonempty ℕ := h315
  have _h313 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h317 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic61 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h321 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h321
  have h323 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h323
  have h322 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h323
    exact (inferInstance))
  let : Nonempty ℕ := h322
  have _h320 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h324 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact134 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact186 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact135 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact136 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic66 _ _ _ Shared03.fact313 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact137 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact343 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact338 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact140 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact344 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact346 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact199 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(DiscreteTopology (sp2)) :=
  propLogic68 _ _ _ Shared01.fact174 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact144 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact339 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact145 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact146 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact147 : ¬(CompactSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact137 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact148 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact183 Shared03.fact335 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact149 : SigmaCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact205 Shared03.fact340 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic68 _ _ _ Shared01.fact195 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic28 _ _ _ _ Shared03.fact311 Shared03.fact320 Shared03.fact341 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic101 _ _ _ Shared01.fact176 fact151 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact153 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h366 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h366
  have h368 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h368
  have h367 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h368
    exact (inferInstance))
  let : Nonempty ℕ := h367
  have _h365 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h369 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact209 Shared03.fact311 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact154 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact153 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact155 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have h375 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h375
  have h377 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h377
  have h376 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h377
    exact (inferInstance))
  let : Nonempty ℕ := h376
  have _h374 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h378 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact203 Shared03.fact318 Shared01.fact209 Shared03.fact311 Shared03.fact327 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact157 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic111 _ _ _ Shared01.fact197 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact158 : SecondCountableTopology (sp2) :=
  propLogic67 _ _ _ Shared01.fact200 Shared03.fact317 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact159 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic66 _ _ _ Shared03.fact332 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h389 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h384 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact158 fact159 h389
  exact h384
private theorem fact161 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact331 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact162 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact175 Shared03.fact328 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact163 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact169 Shared03.fact330 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact164 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact213 Shared03.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact165 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact141 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact166 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ Shared01.fact203 Shared03.fact318 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact167 : ¬(PreconnectedSpace (sp6)) :=
  have _h403 : Nonempty (ℕ → Bool) := inferInstance
  have _h404 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic63 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact168 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h407 : Nonempty (ℕ → Bool) := inferInstance
  have _h408 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic63 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact169 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h411 : Nonempty (ℕ → Bool) := inferInstance
  have _h412 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic63 _ _ _ Shared02.fact251 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact170 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic133 _ _ _ Shared00.fact59 Shared03.fact341 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact171 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  have _h420 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ Shared03.fact343 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact173 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h423 : Nonempty (ℕ → Bool) := inferInstance
  have _h424 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ Shared03.fact338 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h427 : Nonempty (ℕ → Bool) := inferInstance
  have _h428 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ Shared03.fact344 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h431 : Nonempty (ℕ → Bool) := inferInstance
  have _h432 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic59 _ _ _ Shared03.fact346 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact176 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h435 : Nonempty (ℕ → Bool) := inferInstance
  have _h436 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic63 _ _ _ Shared02.fact255 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact177 : ¬(DiscreteTopology (sp6)) :=
  have _h439 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic80 _ _ Shared02.fact224 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared03.fact339 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact179 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h446 : Nonempty (ℕ → Bool) := inferInstance
  have _h447 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact229 Shared02.fact231 Shared02.fact236 Shared03.fact338 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact180 : ¬(ContractibleSpace (sp6)) :=
  propLogic63 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact181 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic82 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact182 : CompactSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact176 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact183 : LocallyCompactSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact247 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact184 : SigmaCompactSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact260 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact185 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic13 _ _ _ Shared03.fact315 Shared03.fact329 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact186 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic58 _ _ _ _ _ Shared03.fact319 fact185 Shared03.fact340 Shared03.fact312 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic81 _ _ _ Shared02.fact369 fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact188 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic63 _ _ _ Shared02.fact236 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact189 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ Shared03.fact322 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic24 _ _ _ fact189 Shared03.fact314 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h472 : Nonempty (ℕ → Bool) := inferInstance
  have _h473 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact200 Shared03.fact311 fact190 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact192 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact193 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h478 : Nonempty (ℕ → Bool) := inferInstance
  have _h479 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic94 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact200 Shared02.fact202 Shared03.fact311 Shared03.fact317 fact190 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact194 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact195 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h484 : Nonempty (ℕ → Bool) := inferInstance
  have _h485 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic82 _ _ _ Shared01.fact196 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact196 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h488 : Nonempty (ℕ → Bool) := inferInstance
  have _h489 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic98 _ _ _ _ _ Shared03.fact304 Shared03.fact334 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact197 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h492 : Nonempty (ℕ → Bool) := inferInstance
  have _h493 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared03.fact332 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact198 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h496 : Nonempty (ℕ → Bool) := inferInstance
  have _h497 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared03.fact331 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact199 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ _ _ _ _ _ Shared02.fact176 Shared02.fact221 Shared03.fact304 Shared03.fact328 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact200 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact211 Shared03.fact330 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact201 : SecondCountableTopology (sp6) :=
  propLogic62 _ _ _ Shared02.fact195 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact202 : PerfectlyNormalSpace (sp6) :=
  propLogic93 _ _ _ _ _ _ _ _ Shared02.fact176 Shared02.fact188 Shared02.fact190 Shared03.fact304 Shared03.fact319 Shared03.fact308 Shared02.fact195 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact203 : CompletelyNormalSpace (sp6) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp6)))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic19 _ _ _ _ fact201 fact203 fact200 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact181 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact206 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic62 _ _ _ Shared02.fact202 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact207 : ¬(PreconnectedSpace (sp7)) :=
  have h517 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h517
  have _h516 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h517
    exact (inferInstance))
  have _h518 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ Shared03.fact44 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h522 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h522
  have _h521 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h522
    exact (inferInstance))
  have _h523 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ Shared03.fact45 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : LocallyConnectedSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact60 Shared03.fact336 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact210 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic110 _ _ _ Shared03.fact43 Shared03.fact341 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have h533 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h533
  have _h532 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h533
    exact (inferInstance))
  have _h534 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact343 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact213 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have h538 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h538
  have _h537 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h538
    exact (inferInstance))
  have _h539 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact338 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact214 : ¬(TotallySeparatedSpace (sp7)) :=
  have h543 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h543
  have _h542 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h543
    exact (inferInstance))
  have _h544 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact344 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h548 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h548
  have _h547 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h548
    exact (inferInstance))
  have _h549 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact346 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have h553 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h553
  have _h552 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h553
    exact (inferInstance))
  have _h554 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact325 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : ¬(DiscreteTopology (sp7)) :=
  have h558 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h558
  have _h557 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h558
    exact (inferInstance))
  propLogic80 _ _ Shared03.fact326 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact218 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have h562 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h562
  have _h561 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h562
    exact (inferInstance))
  have _h563 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic113 _ _ _ Shared03.fact339 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact219 : SigmaCompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact69 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : RegularSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact65 Shared03.fact329 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : T1Space (sp7) :=
  propLogic13 _ _ _ Shared03.fact72 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have h574 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h574
  have _h573 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h574
    exact (inferInstance))
  have _h575 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic113 _ _ _ Shared03.fact331 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic104 _ _ _ _ _ fact219 fact220 fact221 fact222 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact224 : ¬(ContractibleSpace (sp7)) :=
  propLogic68 _ _ _ Shared03.fact46 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic111 _ _ _ Shared03.fact53 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : CompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact40 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : LocallyCompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact59 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic101 _ _ _ Shared03.fact62 fact186 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic66 _ _ _ fact151 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h592 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h592
  have _h591 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h592
    exact (inferInstance))
  have _h593 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact63 Shared03.fact311 fact190 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact232 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h599 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h599
  have _h598 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h599
    exact (inferInstance))
  have _h600 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact63 Shared03.fact68 Shared03.fact311 Shared03.fact317 fact190 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have h606 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h606
  have _h605 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h606
    exact (inferInstance))
  have _h607 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic111 _ _ _ Shared03.fact66 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact235 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have h611 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h611
  have _h610 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h611
    exact (inferInstance))
  have _h612 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic216 _ _ _ _ _ Shared03.fact304 Shared03.fact334 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have h616 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h616
  have _h615 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h616
    exact (inferInstance))
  have _h617 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic113 _ _ _ Shared03.fact332 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact237 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic233 _ _ _ _ _ _ _ _ Shared03.fact36 Shared03.fact328 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact50 Shared03.fact330 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : SecondCountableTopology (sp7) :=
  propLogic13 _ _ _ Shared03.fact67 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact240 : CompletelyNormalSpace (sp7) :=
  have h628 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h628
  have _h627 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h628
    exact (inferInstance))
  propLogic77 _ _ _ Shared03.fact36 Shared03.fact309 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic19 _ _ _ _ fact239 fact240 fact238 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact242 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact37 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact68 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact244 : ¬(PreconnectedSpace (sp8)) :=
  have h637 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h637
  have _h636 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h637
    exact (inferInstance))
  have _h638 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have h642 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h642
  have _h641 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h642
    exact (inferInstance))
  have _h643 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : LocallyConnectedSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact60 Shared03.fact336 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact248 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic66 _ _ _ Shared03.fact313 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact248 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact250 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact343 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact338 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact344 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact346 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact325 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : ¬(DiscreteTopology (sp8)) :=
  propLogic66 _ _ _ Shared03.fact326 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact256 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact339 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact258 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact259 : CompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact40 Shared03.fact304 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : LocallyCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact59 Shared03.fact335 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact261 : SigmaCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact69 Shared03.fact340 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact263 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic153 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have h683 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h683
  have _h682 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h683
    exact (inferInstance))
  have _h684 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact63 Shared03.fact311 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have h690 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h690
  have _h689 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h690
    exact (inferInstance))
  have _h691 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact68 Shared03.fact318 Shared03.fact63 Shared03.fact311 Shared03.fact327 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic111 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact40 Shared03.fact304 Shared03.fact334 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic66 _ _ _ Shared03.fact332 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact331 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact272 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact52 Shared03.fact328 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact50 Shared03.fact330 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact274 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact75 Shared03.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact37 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact68 Shared03.fact318 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : TopologyByExample.PathPreconnectedSpace (sp3) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact278 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact279 : TopologyByExample.LocallyArcConnectedSpace (sp3) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact280 : LocallyPathConnectedSpace (sp3) :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp3)))
private theorem fact281 : LocallyConnectedSpace (sp3) :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp3)))
private theorem fact282 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact283 : ¬(DiscreteTopology (sp3)) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp3)))
private theorem fact284 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic26 _ _ _ fact279 fact283 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp3)))
private theorem fact285 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact284 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic24 _ _ _ fact280 fact283 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp3)))
private theorem fact287 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic30 _ _ _ fact278 fact283 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact288 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp3)))
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact290 : ¬(IndiscreteTopology (sp3)) :=
  have _h733 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic30 _ _ _ fact278 fact290 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact292 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic23 _ _ _ fact279 fact283 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp3)))
private theorem fact293 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact294 : CompactSpace (sp3) := TopologyByExample.Sphere.compactSpace
private theorem fact295 : SigmaCompactSpace (sp3) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp3)))
private theorem fact296 : TopologicalSpace.MetrizableSpace (sp3) := TopologyByExample.Sphere.metrizableSpace
private theorem fact297 : RegularSpace (sp3) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp3)))
private theorem fact298 : T2Space (sp3) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact299 : T1Space (sp3) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp3)))
private theorem fact300 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact301 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic104 _ _ _ _ _ fact295 fact297 fact299 fact300 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact302 : ¬(ContractibleSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact303 : ¬(TopologyByExample.FixedPointProperty (sp3)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact304 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact305 : LocallyCompactSpace (sp3) :=
  propLogic13 _ _ _ fact297 fact304 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact306 : CountablyCompactSpace (sp3) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp3)))
private theorem fact307 : BaireSpace (sp3) :=
  propLogic13 _ _ _ fact306 fact297 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp3)))
private theorem fact308 : ¬(Subsingleton (sp3)) :=
  have _h760 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact309 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic35 _ _ _ _ _ fact298 fact307 fact295 fact308 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
private theorem fact310 : TopologyByExample.BihomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact311 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic8 _ _ _ fact311 fact283 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp3)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact314 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact315 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp3)))
private theorem fact316 : TopologyByExample.FiniteDimensionalSpace (sp3) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact317 : TopologyByExample.SigmaLocallyFiniteBase (sp3) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (sp3)))
private theorem fact318 : SecondCountableTopology (sp3) :=
  propLogic21 _ _ _ fact306 fact317 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (sp3)))
private theorem fact319 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic22 _ _ _ _ fact316 fact318 fact297 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp3)))
private theorem fact320 : PerfectlyNormalSpace (sp3) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact321 : CompletelyNormalSpace (sp3) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact322 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic19 _ _ _ _ fact318 fact321 fact319 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic13 _ _ _ fact296 fact304 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp3)))
private theorem fact324 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp3)))
private theorem fact325 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic188 _ _ _ Shared03.fact319 Shared03.fact339 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact327 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic2 _ _ Shared03.fact310 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic36 _ _ _ fact327 Shared03.fact341 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact329 : ¬(PreconnectedSpace (sp1)) :=
  have _h794 : Nonempty (ℕ → Bool) := inferInstance
  have h797 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h797
  have h796 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h796
  have _h795 : Nonempty (sp5) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact330 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h800 : Nonempty (ℕ → Bool) := inferInstance
  have h803 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h803
  have h802 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h802
  have _h801 : Nonempty (sp5) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact331 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic147 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact332 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact333 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact209 Shared03.fact209 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact334 : T1Space (sp5) :=
  propLogic60 _ _ _ fact333 Shared03.fact209 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact335 : T1Space (sp1) :=
  propLogic146 _ _ _ Shared02.fact231 fact334 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact336 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact190 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact337 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic63 _ _ _ fact336 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic148 _ _ _ fact337 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact339 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ _ fact335 fact338 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact340 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact216 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact341 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic63 _ _ _ fact340 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact342 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic148 _ _ _ fact341 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact343 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact220 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact344 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic63 _ _ _ fact343 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact345 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic148 _ _ _ fact344 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact346 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact226 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic63 _ _ _ fact346 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic148 _ _ _ fact347 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact349 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic147 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact350 : ¬(DiscreteTopology (sp1)) :=
  propLogic147 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact351 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact215 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact352 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic63 _ _ _ fact351 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact353 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic148 _ _ _ fact352 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact354 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact421 Shared01.fact421 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact355 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic60 _ _ _ fact354 Shared01.fact421 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact356 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic146 _ _ _ Shared02.fact408 fact355 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact357 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact358 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact329 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact359 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact125 Shared03.fact125 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact360 : CompactSpace (sp5) :=
  propLogic60 _ _ _ fact359 Shared03.fact125 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact361 : CompactSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact176 fact360 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact362 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact427 Shared01.fact427 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact363 : LocallyCompactSpace (sp5) :=
  propLogic60 _ _ _ fact362 Shared01.fact427 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact364 : LocallyCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact247 fact363 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact365 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact430 Shared01.fact430 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact366 : SigmaCompactSpace (sp5) :=
  propLogic60 _ _ _ fact365 Shared01.fact430 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact367 : SigmaCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact260 fact366 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic147 _ _ _ Shared02.fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact369 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic54 _ _ Shared01.fact425 Shared01.fact425 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic81 _ _ _ fact369 Shared01.fact425 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact371 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic175 _ _ _ Shared02.fact236 fact370 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact372 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact170 Shared03.fact170 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact373 : LocallyConnectedSpace (sp5) :=
  propLogic60 _ _ _ fact372 Shared03.fact170 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h892 : Nonempty (ℕ → Bool) := inferInstance
  have h895 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h895
  have h894 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h894
  have _h893 : Nonempty (sp5) := inferInstance
  propLogic131 _ _ _ Shared02.fact251 fact373 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact375 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact376 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact141 Shared03.fact141 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact377 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic60 _ _ _ fact376 Shared03.fact141 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact378 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic146 _ _ _ Shared02.fact210 fact377 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic159 _ _ _ _ fact361 fact378 fact342 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (sp1)))
private theorem fact380 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact381 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic170 _ _ _ Shared01.fact196 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h914 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h913 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic249 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared03.fact125 Shared03.fact125 Shared01.fact410 Shared01.fact410 h914
    exact h913
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h915 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h912 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic185 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact359 Shared03.fact125 fact382 Shared01.fact410 h915
    exact h912
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h916 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp5
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h911 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic160 (CompactSpace (sp5)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared02.fact176 fact360 Shared02.fact428 fact383 h916
    exact h911
private theorem fact385 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact418 Shared01.fact418 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact386 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic60 _ _ _ fact385 Shared01.fact418 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact387 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact402 fact386 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact388 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact420 Shared01.fact420 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact389 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact388 Shared01.fact420 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact390 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact406 fact389 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact391 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact417 Shared01.fact417 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact392 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact391 Shared01.fact417 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact393 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact211 fact392 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact394 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact442 Shared01.fact442 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact394 Shared01.fact442 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact430 fact395 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact397 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact127 Shared03.fact127 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic60 _ _ _ fact397 Shared03.fact127 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact181 fact398 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact400 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared03.fact203 Shared03.fact203 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact401 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic60 _ _ _ fact400 Shared03.fact203 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact402 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact202 fact401 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact403 : ¬(PreconnectedSpace (sp5)) :=
  have h955 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h955
  have _h954 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h956 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact404 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h960 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h960
  have _h959 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h961 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact405 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact406 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ _ fact334 fact337 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact407 : ¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared01.fact435 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact408 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic63 _ _ _ fact407 («conditional_rule.sum-scattered» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact409 : ¬(DiscreteTopology (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared03.fact189 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact410 : ¬(DiscreteTopology (sp5)) :=
  propLogic63 _ _ _ fact409 («conditional_rule.sum-discrete» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact411 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact412 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact413 : ¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval)) :=
  propLogic51 _ _ Shared01.fact431 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact414 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic63 _ _ _ fact413 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact415 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic250 _ _ _ _ fact377 fact341 fact360 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-not-compact» (X := (sp5)) (h3 := h3))
private theorem fact416 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact417 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := TopologyByExample.PolishSpaces.threeClosedIntervals_not_cdh
private theorem fact418 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact419 : ¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval)) :=
  propLogic55 _ _ Shared01.fact434 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact420 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic82 _ _ _ fact419 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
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
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact118, fact119, fact83, fact120, fact121, Shared03.fact363, Shared03.fact359, Shared03.fact358, fact54, fact122, fact82, Shared03.fact360, fact95, fact123, fact124, fact56, fact59, fact55, fact125, fact63, fact126, fact127, fact81, fact128, fact129, fact131, fact130, Shared03.fact357, Shared03.fact356, Shared03.fact354, Shared03.fact353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact118) (dec_false fact119) (dec_false fact83) (dec_false fact120) (dec_false fact121) (dec_true Shared03.fact363) (dec_true Shared03.fact359) (dec_true Shared03.fact358) (dec_false fact54) (dec_false fact122) (dec_false fact82) (dec_true Shared03.fact360) (dec_true fact95) (dec_false fact123) (dec_false fact124) (dec_false fact56) (dec_false fact59) (dec_false fact55) (dec_false fact125) (dec_true fact63) (dec_false fact126) (dec_false fact127) (dec_false fact81) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact130) (dec_false Shared03.fact357) (dec_false Shared03.fact356) (dec_false Shared03.fact354) (dec_false Shared03.fact353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared03.fact347, Shared03.fact351⟩, realises28⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact132, fact133, fact134, fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact136, fact145, fact146, fact147, fact148, fact149, fact150, fact152, fact153, fact154, fact155, fact156, fact157, fact160, fact159, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact136) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact159) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact165, fact166⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact187, fact188, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_true fact200) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact205, fact206⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact223, fact224, fact225, fact226, fact227, fact219, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact222, fact237, fact238, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_true fact219) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact222) (dec_true fact237) (dec_true fact238) (dec_true fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact242, fact243⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact244, fact245, fact246, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact248, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact248) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact275, fact276⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact278, fact277, fact281, fact284, fact285, fact286, fact287, fact288, fact291, fact292, fact283, fact293, fact301, fact302, fact303, fact294, fact305, fact295, fact309, fact312, fact311, fact310, fact313, fact289, fact314, fact282, fact315, fact300, fact316, fact319, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact278) (dec_true fact277) (dec_true fact281) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact291) (dec_false fact292) (dec_false fact283) (dec_false fact293) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact294) (dec_true fact305) (dec_true fact295) (dec_false fact309) (dec_false fact312) (dec_true fact311) (dec_true fact310) (dec_true fact313) (dec_false fact289) (dec_false fact314) (dec_false fact282) (dec_false fact315) (dec_false fact300) (dec_true fact316) (dec_true fact319) (dec_true fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact323, fact324⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared03.fact311, Shared03.fact337, Shared03.fact336, fact325, Shared03.fact333, Shared03.fact343, Shared03.fact338, Shared03.fact344, Shared03.fact346, Shared03.fact325, Shared03.fact326, Shared03.fact339, Shared03.fact313, Shared03.fact312, Shared03.fact310, Shared03.fact304, Shared03.fact335, Shared03.fact340, fact186, fact151, fact190, fact326, Shared03.fact327, fact328, Shared03.fact321, Shared03.fact334, Shared03.fact332, Shared03.fact331, Shared03.fact328, Shared03.fact330, Shared03.fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared03.fact311) (dec_true Shared03.fact337) (dec_true Shared03.fact336) (dec_false fact325) (dec_false Shared03.fact333) (dec_false Shared03.fact343) (dec_false Shared03.fact338) (dec_false Shared03.fact344) (dec_false Shared03.fact346) (dec_false Shared03.fact325) (dec_false Shared03.fact326) (dec_false Shared03.fact339) (dec_false Shared03.fact313) (dec_true Shared03.fact312) (dec_true Shared03.fact310) (dec_true Shared03.fact304) (dec_true Shared03.fact335) (dec_true Shared03.fact340) (dec_false fact186) (dec_false fact151) (dec_false fact190) (dec_false fact326) (dec_false Shared03.fact327) (dec_false fact328) (dec_true Shared03.fact321) (dec_false Shared03.fact334) (dec_false Shared03.fact332) (dec_false Shared03.fact331) (dec_true Shared03.fact328) (dec_true Shared03.fact330) (dec_true Shared03.fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared03.fact307, Shared03.fact318⟩, realises100⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact329, fact330, fact331, fact332, fact339, fact338, fact342, fact345, fact348, fact349, fact350, fact353, fact356, fact357, fact358, fact361, fact364, fact367, fact368, fact371, fact374, fact375, fact379, fact380, fact381, fact384, fact378, fact387, fact390, fact393, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact339) (dec_false fact338) (dec_false fact342) (dec_false fact345) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact353) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_true fact361) (dec_true fact364) (dec_true fact367) (dec_false fact368) (dec_false fact371) (dec_false fact374) (dec_false fact375) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact384) (dec_true fact378) (dec_true fact387) (dec_true fact390) (dec_true fact393) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact399, fact402⟩, realises163⟩
-- 0010000000001001110000000111111: three-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(DiscreteTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(ContractibleSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) := ⟨fact403, fact404, fact373, fact405, fact406, fact337, fact341, fact344, fact347, fact408, fact410, fact352, fact355, fact411, fact412, fact360, fact363, fact366, fact414, fact370, fact415, fact416, fact417, fact418, fact420, fact383, fact377, fact386, fact389, fact392, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((unitInterval ⊕ unitInterval) ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact403) (dec_false fact404) (dec_true fact373) (dec_false fact405) (dec_false fact406) (dec_false fact337) (dec_false fact341) (dec_false fact344) (dec_false fact347) (dec_false fact408) (dec_false fact410) (dec_false fact352) (dec_true fact355) (dec_false fact411) (dec_false fact412) (dec_true fact360) (dec_true fact363) (dec_true fact366) (dec_false fact414) (dec_false fact370) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact420) (dec_true fact383) (dec_true fact377) (dec_true fact386) (dec_true fact389) (dec_true fact392) (dec_true fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨((unitInterval ⊕ unitInterval) ⊕ unitInterval), inferInstance, ⟨fact398, fact401⟩, realises164⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
