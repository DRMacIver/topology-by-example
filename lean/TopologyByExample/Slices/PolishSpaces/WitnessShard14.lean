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
import TopologyByExample.Spaces.CWManifoldLandmarks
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
private noncomputable abbrev sp4 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp5 := (unitInterval ⊕ unitInterval) ⊕ unitInterval
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp7 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp8 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp9 := (Circle) ⊕ (TopologyByExample.RSWSpace)
private theorem fact0 : PreconnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared00.fact77 Shared02.fact287 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared00.fact76 Shared02.fact286 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared00.fact100 Shared02.fact309 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic111 _ _ _ Shared00.fact92 Shared02.fact294 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h13 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h16 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h17 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h20 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h21 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h24 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h25 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h28 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h29 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic85 _ _ _ Shared00.fact105 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp4)) :=
  have _h32 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic67 _ _ Shared03.fact336 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h36 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared00.fact103 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : CountablyCompactSpace Circle :=
  propLogic2 _ _ Shared03.fact307 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact13 : BaireSpace Circle :=
  propLogic13 _ _ _ fact12 Shared03.fact320 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h43 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h44 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ fact13 Shared03.fact347 Shared03.fact337 Shared02.fact315 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(ContractibleSpace (sp4)) :=
  propLogic85 _ _ _ Shared00.fact78 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic112 _ _ _ Shared00.fact93 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(CompactSpace (sp4)) :=
  have _h51 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h52 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic83 _ _ _ Shared02.fact281 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(LocallyCompactSpace (sp4)) :=
  have _h55 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h56 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared02.fact308 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(SigmaCompactSpace (sp4)) :=
  have _h59 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h60 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic83 _ _ _ Shared02.fact280 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact102 Shared02.fact310 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic85 _ _ _ Shared03.fact337 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : T2Space (sp4) :=
  propLogic13 _ _ _ Shared03.fact346 Shared02.fact314 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic115 _ _ _ _ fact22 fact18 fact20 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h3 := h3))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact25 : SecondCountableTopology (sp4) :=
  propLogic13 _ _ _ Shared03.fact319 Shared02.fact291 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact309 Shared02.fact278 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : BaireSpace (sp4) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic46 _ _ _ _ _ fact0 fact25 fact27 fact23 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h83 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h84 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared00.fact104 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h87 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h88 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic116 _ _ _ _ _ Shared03.fact307 Shared00.fact97 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h91 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h92 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared00.fact110 Shared02.fact311 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h95 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h96 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared02.fact301 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h100 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared02.fact300 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h103 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h104 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared02.fact298 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h107 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h108 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared02.fact297 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact318 Shared02.fact289 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ¬(PreconnectedSpace (sp0)) :=
  have _h113 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h114 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h117 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h118 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact226 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic85 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact44 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic84 _ _ _ Shared03.fact245 Shared00.fact349 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact247 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  propLogic85 _ _ _ Shared03.fact231 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact53 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ Shared00.fact334 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact54 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact53 Shared00.fact347 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared00.fact340 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic248 _ _ _ _ _ fact54 Shared00.fact347 Shared00.fact345 fact55 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic180 _ _ _ _ Shared00.fact347 Shared00.fact345 fact55 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic85 _ _ _ Shared03.fact240 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
private theorem fact65 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic86 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h171 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h172 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact222 Shared00.fact345 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h177 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  have _h178 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic231 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact224 Shared00.fact337 Shared03.fact222 Shared00.fact345 Shared03.fact227 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic112 _ _ _ Shared03.fact244 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : SecondCountableTopology (sp0) :=
  propLogic84 _ _ _ Shared03.fact223 Shared00.fact338 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic85 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h189 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h184 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact71 fact72 h189
  exact h184
private theorem fact74 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact343 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact342 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact340 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact339 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic84 _ _ _ Shared03.fact219 Shared00.fact333 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic84 _ _ _ Shared03.fact224 Shared00.fact337 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(PreconnectedSpace (sp9)) :=
  have _h203 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h204 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h207 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h208 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact83 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic62 _ _ _ Shared00.fact345 fact83 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic83 _ _ _ fact84 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact87 : T1Space (sp9) :=
  propLogic84 _ _ _ Shared03.fact347 Shared00.fact348 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact110 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic3 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact109 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact111 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact113 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact105 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(DiscreteTopology (sp9)) :=
  propLogic85 _ _ _ Shared03.fact336 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact103 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact96 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic0 _ _ Shared00.fact345 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
private theorem fact97 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic84 _ _ _ Shared03.fact329 fact96 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact98 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact99 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact100 : ¬(CompactSpace (sp9)) :=
  propLogic83 _ _ _ fact57 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic83 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact102 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic83 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic85 _ _ _ Shared00.fact102 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact104 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic86 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h255 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h256 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared00.fact345 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h261 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h262 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact318 Shared00.fact337 Shared00.fact77 Shared00.fact345 fact82 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact109 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic112 _ _ _ Shared00.fact104 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : SecondCountableTopology (sp9) :=
  propLogic84 _ _ _ Shared03.fact319 Shared00.fact338 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact111 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic85 _ _ _ Shared03.fact325 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h273 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h268 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact110 fact111 h273
  exact h268
private theorem fact113 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic83 _ _ _ Shared00.fact343 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared00.fact342 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared00.fact340 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact116 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic83 _ _ _ Shared00.fact339 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic84 _ _ _ Shared03.fact309 Shared00.fact333 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic84 _ _ _ Shared03.fact318 Shared00.fact337 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic102 _ _ _ Shared00.fact345 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact121 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic23 _ _ _ Shared00.fact334 fact55 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic34 _ _ fact64 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic25 _ _ _ fact64 fact83 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact130 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
private theorem fact131 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared00.fact340 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h311 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * - 
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h308 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared00.fact338 fact131 h311
  exact h308
private theorem fact133 : ¬(PreconnectedSpace (sp2)) :=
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
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact134 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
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
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact135 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic85 _ _ _ Shared02.fact263 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact136 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact137 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic83 _ _ _ Shared02.fact327 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact138 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact139 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact357 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact140 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact354 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact141 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact358 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact360 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic85 _ _ _ Shared02.fact269 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact144 : ¬(DiscreteTopology (sp2)) :=
  propLogic85 _ _ _ Shared02.fact259 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact355 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact146 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact147 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact148 : ¬(CompactSpace (sp2)) :=
  propLogic85 _ _ _ Shared02.fact248 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact149 : LocallyCompactSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact262 Shared02.fact351 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : SigmaCompactSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact272 Shared02.fact348 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic85 _ _ _ Shared02.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic27 _ _ _ _ Shared02.fact325 Shared02.fact334 Shared02.fact356 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic110 _ _ _ Shared02.fact261 fact152 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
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
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact273 Shared02.fact325 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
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
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact271 Shared02.fact332 Shared02.fact273 Shared02.fact325 Shared02.fact341 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact157 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic112 _ _ _ Shared02.fact268 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact159 : SecondCountableTopology (sp2) :=
  propLogic84 _ _ _ Shared02.fact270 Shared02.fact331 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact160 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic83 _ _ _ Shared02.fact346 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h389 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h384 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact159 fact160 h389
  exact h384
private theorem fact162 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic83 _ _ _ Shared02.fact345 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact163 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact260 Shared02.fact342 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact164 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact255 Shared02.fact344 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact165 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact277 Shared02.fact359 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact166 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact249 Shared02.fact321 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact167 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic84 _ _ _ Shared02.fact271 Shared02.fact332 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact168 : ¬(PreconnectedSpace (sp6)) :=
  have _h403 : Nonempty (ℕ → Bool) := inferInstance
  have _h404 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic69 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h407 : Nonempty (ℕ → Bool) := inferInstance
  have _h408 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic69 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact170 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h411 : Nonempty (ℕ → Bool) := inferInstance
  have _h412 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic69 _ _ _ Shared03.fact190 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact171 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic133 _ _ _ Shared00.fact59 Shared02.fact356 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact172 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  have _h420 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic65 _ _ _ Shared02.fact357 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h423 : Nonempty (ℕ → Bool) := inferInstance
  have _h424 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic65 _ _ _ Shared02.fact354 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h427 : Nonempty (ℕ → Bool) := inferInstance
  have _h428 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic65 _ _ _ Shared02.fact358 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h431 : Nonempty (ℕ → Bool) := inferInstance
  have _h432 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic65 _ _ _ Shared02.fact360 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact177 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h435 : Nonempty (ℕ → Bool) := inferInstance
  have _h436 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic69 _ _ _ Shared03.fact199 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(DiscreteTopology (sp6)) :=
  have _h439 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic67 _ _ Shared03.fact184 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact179 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ Shared02.fact355 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact180 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h446 : Nonempty (ℕ → Bool) := inferInstance
  have _h447 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact192 Shared03.fact312 Shared03.fact188 Shared02.fact354 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact181 : ¬(ContractibleSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic66 _ _ _ Shared00.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact183 : CompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact178 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact184 : LocallyCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact300 Shared02.fact351 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact185 : SigmaCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact159 Shared02.fact348 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact186 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic13 _ _ _ Shared02.fact329 Shared02.fact343 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic28 _ _ _ _ _ Shared02.fact333 fact186 Shared02.fact348 Shared02.fact326 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact188 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic70 _ _ _ Shared03.fact194 fact187 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact189 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic69 _ _ _ Shared03.fact188 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact190 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ Shared02.fact336 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic25 _ _ _ fact190 Shared02.fact328 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h472 : Nonempty (ℕ → Bool) := inferInstance
  have _h473 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact204 Shared02.fact325 fact191 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h478 : Nonempty (ℕ → Bool) := inferInstance
  have _h479 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic92 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact204 Shared03.fact201 Shared02.fact325 Shared02.fact331 fact191 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h484 : Nonempty (ℕ → Bool) := inferInstance
  have _h485 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic66 _ _ _ Shared03.fact197 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact197 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h488 : Nonempty (ℕ → Bool) := inferInstance
  have _h489 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic96 _ _ _ _ _ Shared02.fact318 Shared02.fact350 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact198 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h492 : Nonempty (ℕ → Bool) := inferInstance
  have _h493 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ Shared02.fact346 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact199 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h496 : Nonempty (ℕ → Bool) := inferInstance
  have _h497 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic68 _ _ _ Shared02.fact345 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact200 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic94 _ _ _ _ _ _ _ _ Shared03.fact178 Shared03.fact181 Shared02.fact318 Shared02.fact342 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact174 Shared02.fact344 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact202 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ _ Shared03.fact163 Shared02.fact331 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact203 : PerfectlyNormalSpace (sp6) :=
  propLogic91 _ _ _ _ _ _ _ _ Shared03.fact178 Shared03.fact167 Shared02.fact163 Shared02.fact318 Shared02.fact333 Shared02.fact322 Shared03.fact163 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact204 : CompletelyNormalSpace (sp6) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp6)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic19 _ _ _ _ fact202 fact204 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact145 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact207 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact201 Shared02.fact332 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : ¬(PreconnectedSpace (sp7)) :=
  have h517 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h517
  have _h516 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h517
    exact (inferInstance))
  have _h518 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic85 _ _ _ Shared03.fact112 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h522 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h522
  have _h521 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h522
    exact (inferInstance))
  have _h523 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic85 _ _ _ Shared03.fact113 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact210 : LocallyConnectedSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact129 Shared02.fact352 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic111 _ _ _ Shared03.fact111 Shared02.fact356 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact212 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have h533 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h533
  have _h532 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h533
    exact (inferInstance))
  have _h534 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared02.fact357 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact214 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have h538 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h538
  have _h537 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h538
    exact (inferInstance))
  have _h539 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared02.fact354 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : ¬(TotallySeparatedSpace (sp7)) :=
  have h543 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h543
  have _h542 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h543
    exact (inferInstance))
  have _h544 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared02.fact358 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h548 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h548
  have _h547 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h548
    exact (inferInstance))
  have _h549 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared02.fact360 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have h553 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h553
  have _h552 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h553
    exact (inferInstance))
  have _h554 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic83 _ _ _ Shared02.fact339 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact218 : ¬(DiscreteTopology (sp7)) :=
  have h558 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h558
  have _h557 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h558
    exact (inferInstance))
  propLogic67 _ _ Shared02.fact340 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact219 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have h562 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h562
  have _h561 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h562
    exact (inferInstance))
  have _h563 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic114 _ _ _ Shared02.fact355 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : SigmaCompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact137 Shared02.fact348 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : RegularSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact133 Shared02.fact343 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : T1Space (sp7) :=
  propLogic13 _ _ _ Shared03.fact140 Shared02.fact334 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have h574 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h574
  have _h573 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h574
    exact (inferInstance))
  have _h575 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic114 _ _ _ Shared02.fact345 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic44 _ _ _ _ _ fact220 fact221 fact222 fact223 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact225 : ¬(ContractibleSpace (sp7)) :=
  propLogic85 _ _ _ Shared03.fact114 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic112 _ _ _ Shared03.fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : CompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact107 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : LocallyCompactSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact128 Shared02.fact351 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic110 _ _ _ Shared03.fact130 fact187 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic83 _ _ _ fact152 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h592 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h592
  have _h591 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h592
    exact (inferInstance))
  have _h593 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared02.fact325 fact191 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact233 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h599 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h599
  have _h598 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h599
    exact (inferInstance))
  have _h600 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared03.fact136 Shared02.fact325 Shared02.fact331 fact191 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact234 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact235 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have h606 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h606
  have _h605 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h606
    exact (inferInstance))
  have _h607 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic112 _ _ _ Shared03.fact134 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have h611 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h611
  have _h610 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h611
    exact (inferInstance))
  have _h612 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic216 _ _ _ _ _ Shared02.fact318 Shared02.fact350 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have h616 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h616
  have _h615 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h616
    exact (inferInstance))
  have _h617 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic114 _ _ _ Shared02.fact346 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic234 _ _ _ _ _ _ _ _ Shared03.fact103 Shared02.fact342 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact118 Shared02.fact344 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact240 : SecondCountableTopology (sp7) :=
  propLogic13 _ _ _ Shared03.fact135 Shared02.fact331 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : CompletelyNormalSpace (sp7) :=
  have h628 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h628
  have _h627 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h628
    exact (inferInstance))
  propLogic97 _ _ _ Shared03.fact103 Shared02.fact323 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic19 _ _ _ _ fact240 fact241 fact239 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact104 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact244 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic13 _ _ _ Shared03.fact136 Shared02.fact332 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(PreconnectedSpace (sp8)) :=
  have h637 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h637
  have _h636 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h637
    exact (inferInstance))
  have _h638 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have h642 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h642
  have _h641 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h642
    exact (inferInstance))
  have _h643 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : LocallyConnectedSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact129 Shared02.fact352 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact249 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic83 _ _ _ Shared02.fact327 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact249 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact357 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact354 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact358 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact360 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact339 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact256 : ¬(DiscreteTopology (sp8)) :=
  propLogic83 _ _ _ Shared02.fact340 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact355 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact259 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact260 : CompactSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact107 Shared02.fact318 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact261 : LocallyCompactSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact128 Shared02.fact351 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : SigmaCompactSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact137 Shared02.fact348 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic85 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic153 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have h683 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h683
  have _h682 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h683
    exact (inferInstance))
  have _h684 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared02.fact325 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have h690 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h690
  have _h689 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h690
    exact (inferInstance))
  have _h691 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic220 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact136 Shared02.fact332 Shared03.fact131 Shared02.fact325 Shared02.fact341 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact269 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic112 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact270 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact107 Shared02.fact318 Shared02.fact350 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic83 _ _ _ Shared02.fact346 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic83 _ _ _ Shared02.fact345 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact120 Shared02.fact342 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact274 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact118 Shared02.fact344 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact143 Shared02.fact359 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact104 Shared02.fact321 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic84 _ _ _ Shared03.fact136 Shared02.fact332 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : TopologyByExample.PathPreconnectedSpace (sp3) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact279 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact280 : TopologyByExample.CWComplexSpace (sp3) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact281 : LocallyConnectedSpace (sp3) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp3)))
private theorem fact282 : TopologyByExample.LocallyArcConnectedSpace (sp3) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact283 : CompactSpace (sp3) := TopologyByExample.Sphere.compactSpace
private theorem fact284 : ¬(Finite (sp3)) := TopologyByExample.Sphere.not_finite
private theorem fact285 : ¬(DiscreteTopology (sp3)) :=
  propLogic23 _ _ _ fact283 fact284 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (sp3)))
private theorem fact286 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic102 _ _ _ fact282 fact285 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp3)))
private theorem fact287 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact288 : LocallyPathConnectedSpace (sp3) :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp3)))
private theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic25 _ _ _ fact288 fact285 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp3)))
private theorem fact290 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic29 _ _ _ fact279 fact285 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact291 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp3)))
private theorem fact292 : TopologicalSpace.MetrizableSpace (sp3) := TopologyByExample.Sphere.metrizableSpace
private theorem fact293 : T2Space (sp3) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact294 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact295 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic26 _ _ _ _ _ fact283 fact293 fact292 fact294 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp3)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic24 _ _ _ fact282 fact285 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp3)))
private theorem fact297 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact298 : SigmaCompactSpace (sp3) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp3)))
private theorem fact299 : RegularSpace (sp3) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp3)))
private theorem fact300 : T1Space (sp3) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp3)))
private theorem fact301 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact302 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic44 _ _ _ _ _ fact298 fact299 fact300 fact301 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact303 : ¬(ContractibleSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact304 : ¬(TopologyByExample.FixedPointProperty (sp3)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact305 : LocallyCompactSpace (sp3) :=
  propLogic20 _ _ _ fact280 fact283 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp3)))
private theorem fact306 : CountablyCompactSpace (sp3) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp3)))
private theorem fact307 : BaireSpace (sp3) :=
  propLogic13 _ _ _ fact306 fact299 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp3)))
private theorem fact308 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact309 : ¬(Subsingleton (sp3)) :=
  have _h755 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic90 _ _ _ _ _ fact293 fact307 fact298 fact309 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
private theorem fact311 : TopologyByExample.BihomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact312 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact313 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic8 _ _ _ fact312 fact285 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp3)))
private theorem fact314 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact315 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact316 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic5 _ _ fact301 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp3)))
private theorem fact317 : TopologyByExample.FiniteDimensionalSpace (sp3) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact318 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic20 _ _ _ fact280 fact283 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp3)))
private theorem fact319 : SecondCountableTopology (sp3) :=
  propLogic21 _ _ _ fact292 fact318 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (sp3)))
private theorem fact320 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic22 _ _ _ _ fact317 fact319 fact299 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp3)))
private theorem fact321 : PerfectlyNormalSpace (sp3) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact322 : CompletelyNormalSpace (sp3) :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic19 _ _ _ _ fact319 fact322 fact320 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact324 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic13 _ _ _ fact292 fact324 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp3)))
private theorem fact326 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic187 _ _ _ Shared02.fact333 Shared02.fact355 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact327 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact328 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic2 _ _ Shared02.fact324 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic31 _ _ _ fact328 Shared02.fact356 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact330 : ¬(PreconnectedSpace (sp1)) :=
  have _h789 : Nonempty (ℕ → Bool) := inferInstance
  have h792 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h792
  have h791 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h791
  have _h790 : Nonempty (sp5) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact331 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h795 : Nonempty (ℕ → Bool) := inferInstance
  have h798 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h798
  have h797 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h797
  have _h796 : Nonempty (sp5) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact332 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact333 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact334 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact102 Shared01.fact102 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact335 : T1Space (sp5) :=
  propLogic79 _ _ _ fact334 Shared01.fact102 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact336 : T1Space (sp1) :=
  propLogic146 _ _ _ Shared03.fact312 fact335 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact337 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact95 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact337 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact339 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic148 _ _ _ fact338 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact340 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ _ fact336 fact339 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact341 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact105 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact342 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic69 _ _ _ fact341 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact343 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic148 _ _ _ fact342 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact344 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact107 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact345 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic69 _ _ _ fact344 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact346 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic148 _ _ _ fact345 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact347 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact110 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ fact347 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic148 _ _ _ fact348 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact199 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact351 : ¬(DiscreteTopology (sp1)) :=
  propLogic147 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact352 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact104 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact353 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic69 _ _ _ fact352 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact354 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic148 _ _ _ fact353 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact355 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact400 Shared01.fact400 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact356 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ fact355 Shared01.fact400 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact357 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic146 _ _ _ Shared03.fact330 fact356 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact358 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact331 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact359 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact330 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact360 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact47 Shared01.fact47 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact361 : CompactSpace (sp5) :=
  propLogic79 _ _ _ fact360 Shared01.fact47 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact362 : CompactSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact178 fact361 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact363 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact402 Shared01.fact402 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact364 : LocallyCompactSpace (sp5) :=
  propLogic79 _ _ _ fact363 Shared01.fact402 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact365 : LocallyCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact300 fact364 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact366 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact403 Shared01.fact403 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact367 : SigmaCompactSpace (sp5) :=
  propLogic79 _ _ _ fact366 Shared01.fact403 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact368 : SigmaCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact159 fact367 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact369 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic40 _ _ Shared01.fact401 Shared01.fact401 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact371 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic70 _ _ _ fact370 Shared01.fact401 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact372 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic174 _ _ _ Shared03.fact188 fact371 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact373 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact82 Shared01.fact82 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact374 : LocallyConnectedSpace (sp5) :=
  propLogic79 _ _ _ fact373 Shared01.fact82 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact375 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h887 : Nonempty (ℕ → Bool) := inferInstance
  have h890 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h890
  have h889 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  let : Nonempty (unitInterval ⊕ unitInterval) := h889
  have _h888 : Nonempty (sp5) := inferInstance
  propLogic131 _ _ _ Shared03.fact190 fact374 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact376 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact377 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact396 Shared01.fact396 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact378 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic79 _ _ _ fact377 Shared01.fact396 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact379 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic146 _ _ _ Shared03.fact173 fact378 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact380 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic30 _ _ _ _ fact362 fact379 fact343 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (sp1)))
private theorem fact381 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact376 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact382 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic169 _ _ _ Shared03.fact197 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h909 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h908 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic249 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared01.fact47 Shared01.fact47 Shared01.fact393 Shared01.fact393 h909
    exact h908
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h910 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h907 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic184 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact360 Shared01.fact47 fact383 Shared01.fact393 h910
    exact h907
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h911 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp5
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp5)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h906 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic159 (CompactSpace (sp5)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact178 fact361 Shared03.fact352 fact384 h911
    exact h906
private theorem fact386 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact398 Shared01.fact398 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact387 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic79 _ _ _ fact386 Shared01.fact398 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact388 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact323 fact387 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact389 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact399 Shared01.fact399 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact390 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact389 Shared01.fact399 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact391 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact327 fact390 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact392 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact397 Shared01.fact397 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact393 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact392 Shared01.fact397 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact394 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact174 fact393 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact407 Shared01.fact407 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact395 Shared01.fact407 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact397 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact354 fact396 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact49 Shared01.fact49 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ fact398 Shared01.fact49 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact400 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact145 fact399 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact401 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic204 _ _ Shared01.fact63 Shared01.fact63 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact402 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ fact401 Shared01.fact63 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact403 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact201 fact402 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact404 : ¬(PreconnectedSpace (sp5)) :=
  have h950 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h950
  have _h949 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h951 : Nonempty unitInterval := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact405 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h955 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h955
  have _h954 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  have _h956 : Nonempty unitInterval := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact406 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact407 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ _ fact335 fact338 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact408 : ¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact406 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact409 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic69 _ _ _ fact408 («conditional_rule.sum-scattered» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact410 : ¬(DiscreteTopology (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact94 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact411 : ¬(DiscreteTopology (sp5)) :=
  propLogic69 _ _ _ fact410 («conditional_rule.sum-discrete» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact412 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact413 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact414 : ¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval)) :=
  propLogic36 _ _ Shared01.fact404 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact415 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic69 _ _ _ fact414 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact416 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic250 _ _ _ _ fact378 fact342 fact361 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-not-compact» (X := (sp5)) (h3 := h3))
private theorem fact417 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact418 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := TopologyByExample.PolishSpaces.threeClosedIntervals_not_cdh
private theorem fact419 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact420 : ¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval)) :=
  propLogic41 _ _ Shared01.fact405 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact421 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic66 _ _ _ fact420 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
-- 1110000000000000000000000000000: product(circle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (PreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.RigidRealPower)), @OrderTopology ((Circle) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact24, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((Circle) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (7 : Nat).testBit i.val) :=
  Core.mk_realises 7 (dec_true fact0) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact26, fact37⟩, realises4⟩
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact38, fact39, fact40, fact41, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact42, fact51, fact52, fact58, fact61, fact62, fact63, fact65, fact66, fact67, fact68, fact69, fact70, fact73, fact72, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact42) (dec_false fact51) (dec_false fact52) (dec_false fact58) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact73) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact78, fact79⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact80, fact81, fact85, fact86, fact89, fact88, fact90, fact91, fact92, fact93, fact94, fact95, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact112, fact111, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact80) (dec_false fact81) (dec_false fact85) (dec_false fact86) (dec_false fact89) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact117, fact118⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact119, fact120, fact84, fact121, fact122, Shared00.fact349, Shared00.fact345, Shared00.fact344, fact55, fact123, fact83, Shared00.fact346, fact96, fact124, fact125, fact57, fact60, fact56, fact126, fact64, fact127, fact128, fact82, fact129, fact130, fact132, fact131, Shared00.fact343, Shared00.fact342, Shared00.fact340, Shared00.fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact119) (dec_false fact120) (dec_false fact84) (dec_false fact121) (dec_false fact122) (dec_true Shared00.fact349) (dec_true Shared00.fact345) (dec_true Shared00.fact344) (dec_false fact55) (dec_false fact123) (dec_false fact83) (dec_true Shared00.fact346) (dec_true fact96) (dec_false fact124) (dec_false fact125) (dec_false fact57) (dec_false fact60) (dec_false fact56) (dec_false fact126) (dec_true fact64) (dec_false fact127) (dec_false fact128) (dec_false fact82) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_false fact131) (dec_false Shared00.fact343) (dec_false Shared00.fact342) (dec_false Shared00.fact340) (dec_false Shared00.fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared00.fact333, Shared00.fact337⟩, realises28⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact133, fact134, fact135, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact137, fact146, fact147, fact148, fact149, fact150, fact151, fact153, fact154, fact155, fact156, fact157, fact158, fact161, fact160, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact137) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact161) (dec_false fact160) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact166, fact167⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact188, fact189, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_false fact188) (dec_false fact189) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact206, fact207⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact224, fact225, fact226, fact227, fact228, fact220, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact223, fact238, fact239, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_true fact220) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact223) (dec_true fact238) (dec_true fact239) (dec_true fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact243, fact244⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact245, fact246, fact247, fact248, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact249, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact249) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact276, fact277⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact279, fact278, fact281, fact286, fact287, fact289, fact290, fact291, fact295, fact296, fact285, fact297, fact302, fact303, fact304, fact283, fact305, fact298, fact310, fact313, fact312, fact311, fact314, fact308, fact315, fact294, fact316, fact301, fact317, fact320, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact279) (dec_true fact278) (dec_true fact281) (dec_false fact286) (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact295) (dec_false fact296) (dec_false fact285) (dec_false fact297) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact283) (dec_true fact305) (dec_true fact298) (dec_false fact310) (dec_false fact313) (dec_true fact312) (dec_true fact311) (dec_true fact314) (dec_false fact308) (dec_false fact315) (dec_false fact294) (dec_false fact316) (dec_false fact301) (dec_true fact317) (dec_true fact320) (dec_true fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact325, fact318⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared02.fact325, Shared02.fact353, Shared02.fact352, fact326, Shared02.fact347, Shared02.fact357, Shared02.fact354, Shared02.fact358, Shared02.fact360, Shared02.fact339, Shared02.fact340, Shared02.fact355, Shared02.fact327, Shared02.fact326, Shared02.fact324, Shared02.fact318, Shared02.fact351, Shared02.fact348, fact187, fact152, fact191, fact327, Shared02.fact341, fact329, Shared02.fact335, Shared02.fact350, Shared02.fact346, Shared02.fact345, Shared02.fact342, Shared02.fact344, Shared02.fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared02.fact325) (dec_true Shared02.fact353) (dec_true Shared02.fact352) (dec_false fact326) (dec_false Shared02.fact347) (dec_false Shared02.fact357) (dec_false Shared02.fact354) (dec_false Shared02.fact358) (dec_false Shared02.fact360) (dec_false Shared02.fact339) (dec_false Shared02.fact340) (dec_false Shared02.fact355) (dec_false Shared02.fact327) (dec_true Shared02.fact326) (dec_true Shared02.fact324) (dec_true Shared02.fact318) (dec_true Shared02.fact351) (dec_true Shared02.fact348) (dec_false fact187) (dec_false fact152) (dec_false fact191) (dec_false fact327) (dec_false Shared02.fact341) (dec_false fact329) (dec_true Shared02.fact335) (dec_false Shared02.fact350) (dec_false Shared02.fact346) (dec_false Shared02.fact345) (dec_true Shared02.fact342) (dec_true Shared02.fact344) (dec_true Shared02.fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared02.fact321, Shared02.fact332⟩, realises100⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact330, fact331, fact332, fact333, fact340, fact339, fact343, fact346, fact349, fact350, fact351, fact354, fact357, fact358, fact359, fact362, fact365, fact368, fact369, fact372, fact375, fact376, fact380, fact381, fact382, fact385, fact379, fact388, fact391, fact394, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact340) (dec_false fact339) (dec_false fact343) (dec_false fact346) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact354) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_true fact362) (dec_true fact365) (dec_true fact368) (dec_false fact369) (dec_false fact372) (dec_false fact375) (dec_false fact376) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact385) (dec_true fact379) (dec_true fact388) (dec_true fact391) (dec_true fact394) (dec_true fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact400, fact403⟩, realises163⟩
-- 0010000000001001110000000111111: three-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(DiscreteTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(ContractibleSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) := ⟨fact404, fact405, fact374, fact406, fact407, fact338, fact342, fact345, fact348, fact409, fact411, fact353, fact356, fact412, fact413, fact361, fact364, fact367, fact415, fact371, fact416, fact417, fact418, fact419, fact421, fact384, fact378, fact387, fact390, fact393, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((unitInterval ⊕ unitInterval) ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact404) (dec_false fact405) (dec_true fact374) (dec_false fact406) (dec_false fact407) (dec_false fact338) (dec_false fact342) (dec_false fact345) (dec_false fact348) (dec_false fact409) (dec_false fact411) (dec_false fact353) (dec_true fact356) (dec_false fact412) (dec_false fact413) (dec_true fact361) (dec_true fact364) (dec_true fact367) (dec_false fact415) (dec_false fact371) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact421) (dec_true fact384) (dec_true fact378) (dec_true fact387) (dec_true fact390) (dec_true fact393) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨((unitInterval ⊕ unitInterval) ⊕ unitInterval), inferInstance, ⟨fact399, fact402⟩, realises164⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
