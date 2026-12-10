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
private noncomputable abbrev sp0 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)
private noncomputable abbrev sp2 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp3 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev sp4 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp6 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp7 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.RSWSpace)
private theorem fact0 : PreconnectedSpace (sp4) :=
  propLogic17 _ _ _ Shared01.fact139 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic17 _ _ _ Shared01.fact138 Shared03.fact301 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp4) :=
  propLogic17 _ _ _ Shared01.fact161 Shared03.fact322 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic115 _ _ _ Shared01.fact154 Shared03.fact309 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty Circle := by
  have h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.RigidRealPower := by
  have h14 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h14
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h13 : Nonempty Circle := condition5
  have _h15 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic69 _ _ _ Shared02.fact408 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h18 : Nonempty Circle := condition5
  have _h19 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic69 _ _ _ Shared02.fact404 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h22 : Nonempty Circle := condition5
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic69 _ _ _ Shared02.fact410 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h26 : Nonempty Circle := condition5
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic69 _ _ _ Shared02.fact419 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h30 : Nonempty Circle := condition5
  have _h31 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic69 _ _ _ Shared01.fact166 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(DiscreteTopology (sp4)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic30 _ _ Shared02.fact386 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h37 : Nonempty Circle := condition5
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic116 _ _ _ Shared02.fact393 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h41 : Nonempty Circle := condition5
  have _h42 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact132 Shared02.fact402 Shared02.fact387 Shared03.fact328 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(ContractibleSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact140 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic116 _ _ _ Shared01.fact155 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(CompactSpace (sp4)) :=
  have _h49 : Nonempty Circle := condition5
  have _h50 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic60 _ _ _ Shared03.fact295 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(LocallyCompactSpace (sp4)) :=
  have _h53 : Nonempty Circle := condition5
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared03.fact321 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(SigmaCompactSpace (sp4)) :=
  have _h57 : Nonempty Circle := condition5
  have _h58 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic60 _ _ _ Shared03.fact294 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic97 _ _ _ Shared01.fact163 Shared03.fact323 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic69 _ _ _ Shared02.fact387 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  have _h66 : Nonempty Circle := condition5
  have _h67 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic60 _ _ _ Shared03.fact330 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic119 _ _ _ fact22 fact20 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact25 : SecondCountableTopology (sp4) :=
  propLogic17 _ _ _ Shared02.fact366 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic17 _ _ _ Shared02.fact358 Shared03.fact296 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : BaireSpace (sp4) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic120 _ _ _ _ _ fact0 fact25 fact27 fact23 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h83 : Nonempty Circle := condition5
  have _h84 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic116 _ _ _ Shared01.fact165 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h87 : Nonempty Circle := condition5
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic121 _ _ _ _ _ Shared02.fact354 Shared02.fact385 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h91 : Nonempty Circle := condition5
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic115 _ _ _ Shared02.fact408 Shared03.fact324 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h95 : Nonempty Circle := condition5
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared03.fact316 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h99 : Nonempty Circle := condition5
  have _h100 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared03.fact315 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h103 : Nonempty Circle := condition5
  have _h104 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared03.fact313 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h107 : Nonempty Circle := condition5
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared03.fact312 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic17 _ _ _ Shared02.fact365 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h113 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty TopologyByExample.RSWSpace := by
  have h115 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h115
private theorem fact40 : ¬(PreconnectedSpace (sp0)) :=
  have _h114 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition38
  have _h116 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h119 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition38
  have _h120 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact380 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic69 _ _ _ Shared03.fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact46 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact395 Shared01.fact323 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact389 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact305 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact304 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(DiscreteTopology (sp0)) :=
  propLogic69 _ _ _ Shared03.fact381 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact390 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53 : ¬(ContractibleSpace (sp0)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact55 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ Shared01.fact308 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic17 _ _ _ fact55 Shared01.fact321 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ Shared01.fact314 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic253 _ _ _ _ _ fact56 Shared01.fact321 Shared01.fact319 fact57 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(CompactSpace (sp0)) :=
  propLogic60 _ _ _ fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic197 _ _ _ _ Shared01.fact321 Shared01.fact319 fact57 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact63 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic60 _ _ _ fact62 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic60 _ _ _ fact58 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact65 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact66 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
private theorem fact67 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic71 _ _ _ fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h173 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h173
private theorem fact69 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h174 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition68
  have _h175 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact279 Shared01.fact319 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact70 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h180 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition68
  have _h181 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact393 Shared01.fact311 Shared00.fact279 Shared01.fact319 Shared00.fact284 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact73 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic116 _ _ _ Shared00.fact301 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact74 : SecondCountableTopology (sp0) :=
  propLogic65 _ _ _ Shared03.fact392 Shared01.fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic69 _ _ _ Shared00.fact289 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h192 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h187 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact74 fact75 h192
  exact h187
private theorem fact77 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact317 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact316 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact314 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic60 _ _ _ Shared01.fact313 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact377 Shared01.fact307 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact393 Shared01.fact311 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact83 : ¬(PreconnectedSpace (sp8)) :=
  have _h206 : Nonempty Circle := condition5
  have _h207 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h210 : Nonempty Circle := condition5
  have _h211 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact86 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact87 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic73 _ _ _ Shared01.fact319 fact86 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic60 _ _ _ fact87 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact90 : T1Space (sp8) :=
  propLogic65 _ _ _ Shared02.fact402 Shared01.fact322 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact408 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic8 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact93 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact404 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact410 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact419 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact166 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(DiscreteTopology (sp8)) :=
  propLogic69 _ _ _ Shared02.fact386 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact393 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact99 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic0 _ _ Shared01.fact319 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
private theorem fact100 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic65 _ _ _ Shared02.fact379 fact99 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(ContractibleSpace (sp8)) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact102 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact103 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ fact59 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact104 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic60 _ _ _ fact62 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact105 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic60 _ _ _ fact58 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact106 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact163 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact107 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic71 _ _ _ fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nontrivial Circle := by
  have h258 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h258
private theorem fact109 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h259 : Nontrivial Circle := condition108
  have _h260 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact139 Shared01.fact319 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h265 : Nontrivial Circle := condition108
  have _h266 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact365 Shared01.fact311 Shared01.fact139 Shared01.fact319 fact85 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic116 _ _ _ Shared01.fact165 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : SecondCountableTopology (sp8) :=
  propLogic65 _ _ _ Shared02.fact366 Shared01.fact312 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic69 _ _ _ Shared02.fact375 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h277 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h272 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact114 fact115 h277
  exact h272
private theorem fact117 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic60 _ _ _ Shared01.fact317 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic60 _ _ _ Shared01.fact316 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic60 _ _ _ Shared01.fact314 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic60 _ _ _ Shared01.fact313 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact121 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic65 _ _ _ Shared02.fact358 Shared01.fact307 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact122 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic65 _ _ _ Shared02.fact365 Shared01.fact311 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic4 _ _ _ Shared01.fact319 fact86 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic47 _ _ _ Shared01.fact308 fact57 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact130 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic86 _ _ fact66 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact131 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ _ fact66 fact86 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact132 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic3 _ _ Shared01.fact314 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h315 : (SecondCountableTopology TopologyByExample.RSWSpace) → (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)
  have h312 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared01.fact312 fact135 h315
  exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty (ℕ → Bool) := by
  have h318 : Nonempty (ℕ → Bool) := inferInstance
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty ℕ := by
  have h321 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h321
  have h320 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h321
    exact (inferInstance))
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h319 : Nonempty (ℕ → Bool) := condition137
  let : Nonempty (ℕ → Bool) := h319
  have h322 : Nonempty ℕ := condition138
  let : Nonempty ℕ := h322
  have h317 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.RigidSquare := by
  have h324 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h324
private theorem fact141 : ¬(PreconnectedSpace (sp2)) :=
  have _h323 : Nonempty ((ℕ → Bool) × (ℕ)) := condition139
  have _h325 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic96 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact142 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h328 : Nonempty ((ℕ → Bool) × (ℕ)) := condition139
  have _h329 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact143 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact280 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact144 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact145 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic60 _ _ _ Shared03.fact341 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact146 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact147 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact370 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact148 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact365 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact371 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact150 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact373 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact286 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact152 : ¬(DiscreteTopology (sp2)) :=
  propLogic69 _ _ _ Shared03.fact276 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact153 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact366 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact154 : ¬(ContractibleSpace (sp2)) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact156 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact265 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact157 : LocallyCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact279 Shared03.fact362 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact158 : SigmaCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact289 Shared03.fact368 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact159 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact283 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact160 : T1Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ Shared03.fact356 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact161 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic9 _ _ _ _ Shared03.fact339 fact160 Shared03.fact349 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic97 _ _ _ Shared03.fact278 fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition163 : Nontrivial TopologyByExample.RigidSquare := by
  have h373 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h373
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h372 : Nonempty ((ℕ → Bool) × (ℕ)) := condition139
  have _h374 : Nontrivial TopologyByExample.RigidSquare := condition163
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact290 Shared03.fact339 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact165 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact166 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h379 : Nonempty ((ℕ → Bool) × (ℕ)) := condition139
  have _h380 : Nontrivial TopologyByExample.RigidSquare := condition163
  propLogic230 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact288 Shared03.fact367 Shared03.fact290 Shared03.fact339 Shared03.fact351 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact168 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic116 _ _ _ Shared03.fact285 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact169 : SecondCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared03.fact287 Shared03.fact345 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact170 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic60 _ _ _ Shared03.fact360 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h391 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h386 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact169 fact170 h391
  exact h386
private theorem fact172 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic60 _ _ _ Shared03.fact355 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact173 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact277 Shared03.fact352 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact272 Shared03.fact354 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact293 Shared03.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact266 Shared03.fact335 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ Shared03.fact288 Shared03.fact367 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(PreconnectedSpace (sp5)) :=
  have _h405 : Nonempty (ℕ → Bool) := condition137
  have _h406 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic32 _ _ _ Shared01.fact71 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact179 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h409 : Nonempty (ℕ → Bool) := condition137
  have _h410 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic32 _ _ _ Shared01.fact73 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact180 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h413 : Nonempty (ℕ → Bool) := condition137
  have _h414 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic32 _ _ _ Shared03.fact240 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact181 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic139 _ _ _ Shared01.fact118 Shared03.fact349 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h421 : Nonempty (ℕ → Bool) := condition137
  have _h422 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic21 _ _ _ Shared03.fact370 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact184 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h425 : Nonempty (ℕ → Bool) := condition137
  have _h426 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic21 _ _ _ Shared03.fact365 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact185 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h429 : Nonempty (ℕ → Bool) := condition137
  have _h430 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic21 _ _ _ Shared03.fact371 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h433 : Nonempty (ℕ → Bool) := condition137
  have _h434 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic21 _ _ _ Shared03.fact373 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h437 : Nonempty (ℕ → Bool) := condition137
  have _h438 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic32 _ _ _ Shared03.fact244 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact188 : ¬(DiscreteTopology (sp5)) :=
  have _h441 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic30 _ _ Shared03.fact219 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact189 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h444 : Nonempty (ℕ → Bool) := condition137
  have _h445 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic25 _ _ _ Shared03.fact366 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact190 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h448 : Nonempty (ℕ → Bool) := condition137
  have _h449 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact224 Shared03.fact225 Shared03.fact227 Shared03.fact365 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact191 : ¬(ContractibleSpace (sp5)) :=
  propLogic32 _ _ _ Shared01.fact74 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic37 _ _ _ Shared01.fact97 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : CompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact180 Shared03.fact332 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact194 : LocallyCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact237 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact195 : SigmaCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact249 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact196 : BaireSpace TopologyByExample.RigidSquare :=
  propLogic17 _ _ _ Shared03.fact343 Shared03.fact353 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidSquare)))
private theorem fact197 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  propLogic42 _ _ _ _ _ Shared03.fact356 fact196 Shared03.fact368 Shared03.fact340 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidSquare)))
private theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic35 _ _ _ Shared03.fact282 fact197 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact199 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic32 _ _ _ Shared03.fact227 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact200 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ Shared03.fact346 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact201 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact202 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic5 _ _ _ fact201 Shared03.fact342 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h476 : Nonempty (ℕ → Bool) := condition137
  have _h477 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic170 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact196 Shared03.fact339 fact202 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact205 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h482 : Nonempty (ℕ → Bool) := condition137
  have _h483 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact196 Shared03.fact197 Shared03.fact339 Shared03.fact345 fact202 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact207 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h488 : Nonempty (ℕ → Bool) := condition137
  have _h489 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic37 _ _ _ Shared03.fact284 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h492 : Nonempty (ℕ → Bool) := condition137
  have _h493 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic108 _ _ _ _ _ Shared03.fact332 Shared03.fact361 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h496 : Nonempty (ℕ → Bool) := condition137
  have _h497 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic25 _ _ _ Shared03.fact360 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact210 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h500 : Nonempty (ℕ → Bool) := condition137
  have _h501 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic25 _ _ _ Shared03.fact355 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic106 _ _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact217 Shared03.fact332 Shared03.fact352 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact212 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact208 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact213 : SecondCountableTopology (sp5) :=
  propLogic23 _ _ _ Shared03.fact193 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact214 : PerfectlyNormalSpace (sp5) :=
  propLogic103 _ _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact188 Shared03.fact190 Shared03.fact332 Shared03.fact356 Shared03.fact336 Shared03.fact193 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : CompletelyNormalSpace (sp5) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp5)))
private theorem fact216 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic16 _ _ _ _ fact213 fact215 fact212 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact183 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact218 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact197 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty Bool := by
  have h521 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h521
  have h520 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h521
    exact (inferInstance))
  exact h520
private theorem fact220 : ¬(PreconnectedSpace (sp6)) :=
  have _h522 : Nonempty Bool := condition219
  have _h523 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic69 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h526 : Nonempty Bool := condition219
  have _h527 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic69 _ _ _ Shared03.fact55 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact222 : LocallyConnectedSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact70 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic115 _ _ _ Shared03.fact53 Shared03.fact349 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact224 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact225 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h536 : Nonempty Bool := condition219
  have _h537 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic60 _ _ _ Shared03.fact370 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h540 : Nonempty Bool := condition219
  have _h541 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic60 _ _ _ Shared03.fact365 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h544 : Nonempty Bool := condition219
  have _h545 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic60 _ _ _ Shared03.fact371 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h548 : Nonempty Bool := condition219
  have _h549 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic60 _ _ _ Shared03.fact373 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h552 : Nonempty Bool := condition219
  have _h553 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic60 _ _ _ Shared03.fact358 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(DiscreteTopology (sp6)) :=
  have _h556 : Nonempty Bool := condition219
  propLogic30 _ _ Shared03.fact359 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h559 : Nonempty Bool := condition219
  have _h560 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic118 _ _ _ Shared03.fact366 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact232 : SigmaCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact79 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : RegularSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact75 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact234 : T1Space (sp6) :=
  propLogic17 _ _ _ Shared03.fact82 fact160 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact235 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h570 : Nonempty Bool := condition219
  have _h571 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic118 _ _ _ Shared03.fact355 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic92 _ _ _ _ _ fact232 fact233 fact234 fact235 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact237 : ¬(ContractibleSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact56 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic116 _ _ _ Shared03.fact63 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : CompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact48 Shared03.fact332 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact240 : LocallyCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact69 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared03.fact72 fact197 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic60 _ _ _ fact161 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h587 : Nonempty Bool := condition219
  have _h588 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic224 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact73 Shared03.fact339 fact202 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact245 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h593 : Nonempty Bool := condition219
  have _h594 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic225 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact73 Shared03.fact78 Shared03.fact339 Shared03.fact345 fact202 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact247 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h599 : Nonempty Bool := condition219
  have _h600 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic116 _ _ _ Shared03.fact76 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h603 : Nonempty Bool := condition219
  have _h604 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic226 _ _ _ _ _ Shared03.fact332 Shared03.fact361 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h607 : Nonempty Bool := condition219
  have _h608 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic118 _ _ _ Shared03.fact360 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic241 _ _ _ _ _ _ _ _ Shared03.fact49 Shared03.fact352 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact60 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : SecondCountableTopology (sp6) :=
  propLogic17 _ _ _ Shared03.fact77 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : CompletelyNormalSpace (sp6) :=
  have _h618 : Nonempty Bool := condition219
  propLogic109 _ _ _ Shared03.fact49 Shared03.fact337 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic16 _ _ _ _ fact252 fact253 fact251 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact255 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact50 Shared03.fact335 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact256 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact78 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : ¬(PreconnectedSpace (sp7)) :=
  have _h626 : Nonempty Bool := condition219
  have _h627 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h630 : Nonempty Bool := condition219
  have _h631 : Nonempty TopologyByExample.RigidSquare := condition140
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact259 : LocallyConnectedSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact70 Shared03.fact363 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact261 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic60 _ _ _ Shared03.fact341 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact263 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact370 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact365 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact371 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact373 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact358 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(DiscreteTopology (sp7)) :=
  propLogic60 _ _ _ Shared03.fact359 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact366 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact270 : ¬(ContractibleSpace (sp7)) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact271 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact272 : CompactSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact48 Shared03.fact332 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : LocallyCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact69 Shared03.fact362 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact274 : SigmaCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact79 Shared03.fact368 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic69 _ _ _ Shared03.fact72 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic166 _ _ _ Shared03.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h670 : Nonempty Bool := condition219
  have _h671 : Nontrivial TopologyByExample.RigidSquare := condition163
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact73 Shared03.fact339 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact279 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h676 : Nonempty Bool := condition219
  have _h677 : Nontrivial TopologyByExample.RigidSquare := condition163
  propLogic230 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact78 Shared03.fact367 Shared03.fact73 Shared03.fact339 Shared03.fact351 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact280 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic116 _ _ _ Shared03.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact282 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact48 Shared03.fact332 Shared03.fact361 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact283 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic60 _ _ _ Shared03.fact360 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact284 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact355 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact285 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact62 Shared03.fact352 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact286 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact60 Shared03.fact354 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact287 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact85 Shared03.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact50 Shared03.fact335 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact289 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic65 _ _ _ Shared03.fact78 Shared03.fact367 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact290 : TopologyByExample.PathPreconnectedSpace (sp3) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact291 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact292 : TopologyByExample.CWComplexSpace (sp3) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact293 : LocallyConnectedSpace (sp3) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp3)))
private theorem fact294 : TopologyByExample.LocallyArcConnectedSpace (sp3) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact295 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact296 : ¬(DiscreteTopology (sp3)) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp3)))
private theorem fact297 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ _ fact294 fact296 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (sp3)))
private theorem fact298 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact299 : LocallyPathConnectedSpace (sp3) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (sp3)))
private theorem fact300 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic5 _ _ _ fact299 fact296 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp3)))
private theorem fact301 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic11 _ _ _ fact291 fact296 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3)))
private theorem fact302 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp3)))
private theorem fact303 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition304 : Nonempty (sp3) := by
  have h719 : Nonempty (sp3) := TopologyByExample.Sphere.nonempty
  exact h719
private theorem fact305 : ¬(IndiscreteTopology (sp3)) :=
  have _h720 : Nonempty (sp3) := condition304
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic11 _ _ _ fact291 fact305 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic76 _ _ _ fact294 fact296 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp3)))
private theorem fact308 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact309 : CompactSpace (sp3) := TopologyByExample.Sphere.compactSpace
private theorem fact310 : SigmaCompactSpace (sp3) :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp3)))
private theorem fact311 : TopologicalSpace.MetrizableSpace (sp3) := TopologyByExample.Sphere.metrizableSpace
private theorem fact312 : RegularSpace (sp3) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp3)))
private theorem fact313 : T2Space (sp3) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact314 : T1Space (sp3) :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp3)))
private theorem fact315 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact316 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic92 _ _ _ _ _ fact310 fact312 fact314 fact315 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp3)))
private theorem fact317 : ¬(ContractibleSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact318 : ¬(TopologyByExample.FixedPointProperty (sp3)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact319 : LocallyCompactSpace (sp3) :=
  propLogic27 _ _ _ fact292 fact309 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp3)))
private theorem fact320 : CountablyCompactSpace (sp3) :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp3)))
private theorem fact321 : BaireSpace (sp3) :=
  propLogic17 _ _ _ fact320 fact312 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (sp3)))
private theorem fact322 : ¬(Subsingleton (sp3)) :=
  have _h745 : Nonempty (sp3) := condition304
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp3)))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic18 _ _ _ _ _ fact313 fact321 fact310 fact322 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
private theorem fact324 : TopologyByExample.BihomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact325 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact326 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic31 _ _ _ fact325 fact296 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp3)))
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact329 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp3)))
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace (sp3) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact331 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic27 _ _ _ fact292 fact309 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp3)))
private theorem fact332 : SecondCountableTopology (sp3) :=
  propLogic45 _ _ _ fact311 fact331 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (sp3)))
private theorem fact333 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic7 _ _ _ _ fact330 fact332 fact312 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp3)))
private theorem fact334 : PerfectlyNormalSpace (sp3) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact335 : CompletelyNormalSpace (sp3) :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic16 _ _ _ _ fact332 fact335 fact333 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact337 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic17 _ _ _ fact311 fact337 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp3)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic90 _ _ _ Shared03.fact356 Shared03.fact366 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact340 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact341 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic2 _ _ Shared03.fact338 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic48 _ _ _ fact341 Shared03.fact349 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact343 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact345 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact346 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact347 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact348 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact350 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic48 _ _ _ fact348 fact349 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact351 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact352 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact353 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact352 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact354 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact355 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic11 _ _ _ fact343 fact354 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic47 _ _ _ fact347 fact355 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact357 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact358 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact359 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact360 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact361 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact362 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact363 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact364 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact365 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact366 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact367 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic42 _ _ _ _ _ fact348 fact366 fact365 fact362 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact368 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact369 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact358 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic9 _ _ _ _ fact343 fact368 fact369 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact371 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact372 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact373 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact374 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic27 _ _ _ fact347 fact373 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact375 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic45 _ _ _ fact347 fact374 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact376 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic19 _ _ _ fact343 fact371 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact377 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic90 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact378 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact379 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h831 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h830 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact343 fact345 h831
  exact h830
private theorem fact381 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact382 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact383 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic54 _ _ _ _ _ fact365 fact382 fact368 fact360 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact384 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact385 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic7 _ _ _ _ fact384 fact375 fact382 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact386 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact387 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact388 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic16 _ _ _ _ fact375 fact387 fact385 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty unitInterval := by
  have h850 : Nonempty unitInterval := inferInstance
  exact h850
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition390 : Nonempty (unitInterval ⊕ unitInterval) := by
  have h851 : Nonempty unitInterval := condition389
  let : Nonempty unitInterval := h851
  have h849 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  exact h849
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition391 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := by
  have h852 : Nonempty (unitInterval ⊕ unitInterval) := condition390
  let : Nonempty (unitInterval ⊕ unitInterval) := h852
  have h848 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
  exact h848
private theorem fact392 : ¬(PreconnectedSpace (sp1)) :=
  have _h847 : Nonempty (ℕ → Bool) := condition137
  have _h853 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition391
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact393 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h856 : Nonempty (ℕ → Bool) := condition137
  have _h857 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition391
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact394 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic160 _ _ _ Shared03.fact240 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact395 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact396 : T1Space ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact438 Shared03.fact416 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact397 : T1Space (sp1) :=
  propLogic159 _ _ _ Shared03.fact225 fact396 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact398 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact445 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact399 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic161 _ _ _ fact398 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact400 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ _ fact397 fact399 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact401 : ¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact440 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact402 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic161 _ _ _ fact401 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact403 : ¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact447 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact404 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic161 _ _ _ fact403 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact405 : ¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact454 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic161 _ _ _ fact405 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact407 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic160 _ _ _ Shared03.fact244 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact408 : ¬(DiscreteTopology (sp1)) :=
  propLogic160 _ _ _ Shared03.fact219 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact409 : ¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact432 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact410 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic161 _ _ _ fact409 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact411 : TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact412 Shared03.fact411 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact412 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic159 _ _ _ Shared02.fact380 fact411 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact413 : ¬(ContractibleSpace (sp1)) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact414 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact415 : CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact398 Shared03.fact397 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact416 : CompactSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact180 fact415 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact417 : LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact425 Shared03.fact424 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact418 : LocallyCompactSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact237 fact417 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact419 : SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact437 Shared03.fact436 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact420 : SigmaCompactSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact249 fact419 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact421 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic160 _ _ _ Shared03.fact282 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact422 : ¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic35 _ _ _ Shared03.fact420 Shared03.fact419 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact423 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic190 _ _ _ Shared03.fact227 fact422 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact424 : LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact427 Shared03.fact426 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h922 : Nonempty (ℕ → Bool) := condition137
  have _h923 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition391
  propLogic137 _ _ _ Shared03.fact240 fact424 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact427 : SecondCountableTopology (unitInterval ⊕ unitInterval) :=
  propLogic50 _ _ Shared03.fact448 Shared03.fact448 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact428 : SecondCountableTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ fact427 Shared03.fact448 («conditional_rule.sum-second-countable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact429 : SecondCountableTopology (sp1) :=
  propLogic159 _ _ _ Shared03.fact193 fact428 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact430 : ¬(TopologyByExample.OpenOrbitsSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic32 _ _ _ Shared03.fact430 («conditional_rule.sum-open-orbits» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact431 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic161 _ _ _ fact430 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact432 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact429 fact431 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact433 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact434 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic192 _ _ _ Shared03.fact284 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h945 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h944 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := propLogic201 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared03.fact398 Shared03.fact397 Shared03.fact422 Shared03.fact421 h945
    exact h944
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h946 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (unitInterval ⊕ unitInterval) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)))
    have h943 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic173 (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact180 fact415 Shared03.fact267 fact435 h946
    exact h943
private theorem fact437 : TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact408 Shared03.fact403 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact438 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic159 _ _ _ Shared03.fact207 fact437 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact439 : TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact407 Shared03.fact406 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact440 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic159 _ _ _ Shared02.fact372 fact439 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact441 : TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact410 Shared03.fact409 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact442 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic159 _ _ _ Shared02.fact377 fact441 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact443 : TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact405 Shared03.fact404 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact444 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact208 fact443 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact445 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact451 Shared03.fact450 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact446 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic159 _ _ _ Shared02.fact417 fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact447 : TopologicalSpace.IsCompletelyMetrizableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact402 Shared03.fact401 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact448 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact183 fact447 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact449 : TopologicalSpace.SeparableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic56 _ _ _ Shared03.fact435 Shared03.fact434 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact450 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic159 _ _ _ Shared03.fact197 fact449 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
-- 1110000000000000000000000000000: product(circle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (PreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.RigidRealPower)), @OrderTopology ((Circle) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact24, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((Circle) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (7 : Nat).testBit i.val) :=
  Core.mk_realises 7 (dec_true fact0) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact26, fact37⟩, realises4⟩
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact40, fact41, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact44, fact53, fact54, fact60, fact63, fact64, fact65, fact67, fact69, fact70, fact71, fact72, fact73, fact76, fact75, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact44) (dec_false fact53) (dec_false fact54) (dec_false fact60) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact76) (dec_false fact75) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact81, fact82⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact83, fact84, fact88, fact89, fact92, fact91, fact93, fact94, fact95, fact96, fact97, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact109, fact110, fact111, fact112, fact113, fact116, fact115, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact83) (dec_false fact84) (dec_false fact88) (dec_false fact89) (dec_false fact92) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact116) (dec_false fact115) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact121, fact122⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact123, fact124, fact87, fact125, fact126, Shared01.fact323, Shared01.fact319, Shared01.fact318, fact57, fact127, fact86, Shared01.fact320, fact99, fact128, fact129, fact59, fact62, fact58, fact130, fact66, fact131, fact132, fact85, fact133, fact134, fact136, fact135, Shared01.fact317, Shared01.fact316, Shared01.fact314, Shared01.fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact123) (dec_false fact124) (dec_false fact87) (dec_false fact125) (dec_false fact126) (dec_true Shared01.fact323) (dec_true Shared01.fact319) (dec_true Shared01.fact318) (dec_false fact57) (dec_false fact127) (dec_false fact86) (dec_true Shared01.fact320) (dec_true fact99) (dec_false fact128) (dec_false fact129) (dec_false fact59) (dec_false fact62) (dec_false fact58) (dec_false fact130) (dec_true fact66) (dec_false fact131) (dec_false fact132) (dec_false fact85) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact135) (dec_false Shared01.fact317) (dec_false Shared01.fact316) (dec_false Shared01.fact314) (dec_false Shared01.fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared01.fact307, Shared01.fact311⟩, realises28⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact141, fact142, fact143, fact144, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact145, fact154, fact155, fact156, fact157, fact158, fact159, fact162, fact164, fact165, fact166, fact167, fact168, fact171, fact170, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact145) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact171) (dec_false fact170) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact176, fact177⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact198, fact199, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_false fact198) (dec_false fact199) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_true fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact217, fact218⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact236, fact237, fact238, fact239, fact240, fact232, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact235, fact250, fact251, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_true fact232) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact235) (dec_true fact250) (dec_true fact251) (dec_true fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact255, fact256⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact257, fact258, fact259, fact260, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact261, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact261) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact288, fact289⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact291, fact290, fact293, fact297, fact298, fact300, fact301, fact302, fact306, fact307, fact296, fact308, fact316, fact317, fact318, fact309, fact319, fact310, fact323, fact326, fact325, fact324, fact327, fact303, fact328, fact295, fact329, fact315, fact330, fact333, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact291) (dec_true fact290) (dec_true fact293) (dec_false fact297) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact306) (dec_false fact307) (dec_false fact296) (dec_false fact308) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact309) (dec_true fact319) (dec_true fact310) (dec_false fact323) (dec_false fact326) (dec_true fact325) (dec_true fact324) (dec_true fact327) (dec_false fact303) (dec_false fact328) (dec_false fact295) (dec_false fact329) (dec_false fact315) (dec_true fact330) (dec_true fact333) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact338, fact331⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared03.fact339, Shared03.fact364, Shared03.fact363, fact339, Shared03.fact347, Shared03.fact370, Shared03.fact365, Shared03.fact371, Shared03.fact373, Shared03.fact358, Shared03.fact359, Shared03.fact366, Shared03.fact341, Shared03.fact340, Shared03.fact338, Shared03.fact332, Shared03.fact362, Shared03.fact368, fact197, fact161, fact202, fact340, Shared03.fact351, fact342, Shared03.fact346, Shared03.fact361, Shared03.fact360, Shared03.fact355, Shared03.fact352, Shared03.fact354, Shared03.fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared03.fact339) (dec_true Shared03.fact364) (dec_true Shared03.fact363) (dec_false fact339) (dec_false Shared03.fact347) (dec_false Shared03.fact370) (dec_false Shared03.fact365) (dec_false Shared03.fact371) (dec_false Shared03.fact373) (dec_false Shared03.fact358) (dec_false Shared03.fact359) (dec_false Shared03.fact366) (dec_false Shared03.fact341) (dec_true Shared03.fact340) (dec_true Shared03.fact338) (dec_true Shared03.fact332) (dec_true Shared03.fact362) (dec_true Shared03.fact368) (dec_false fact197) (dec_false fact161) (dec_false fact202) (dec_false fact340) (dec_false Shared03.fact351) (dec_false fact342) (dec_true Shared03.fact346) (dec_false Shared03.fact361) (dec_false Shared03.fact360) (dec_false Shared03.fact355) (dec_true Shared03.fact352) (dec_true Shared03.fact354) (dec_true Shared03.fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared03.fact335, Shared03.fact367⟩, realises100⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact343, fact344, fact345, fact350, fact351, fact349, fact352, fact353, fact355, fact356, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact367, fact370, fact371, fact372, fact377, fact378, fact379, fact380, fact381, fact383, fact384, fact385, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact350) (dec_false fact351) (dec_false fact349) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact367) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact346, fact374⟩, realises110⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact392, fact393, fact394, fact395, fact400, fact399, fact402, fact404, fact406, fact407, fact408, fact410, fact412, fact413, fact414, fact416, fact418, fact420, fact421, fact423, fact425, fact426, fact432, fact433, fact434, fact436, fact438, fact440, fact442, fact444, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact400) (dec_false fact399) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact410) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_true fact416) (dec_true fact418) (dec_true fact420) (dec_false fact421) (dec_false fact423) (dec_false fact425) (dec_false fact426) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact436) (dec_true fact438) (dec_true fact440) (dec_true fact442) (dec_true fact444) (dec_true fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact448, fact450⟩, realises163⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
