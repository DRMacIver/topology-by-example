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
private noncomputable abbrev sp5 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp7 := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp8 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp9 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp10 := (Unit) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp11 := (Circle) ⊕ (TopologyByExample.RSWSpace)
private theorem fact0 : PreconnectedSpace (sp5) :=
  propLogic5 _ _ _ Shared01.fact11 Shared00.fact333 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic5 _ _ _ Shared01.fact10 Shared00.fact332 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp5) :=
  propLogic5 _ _ _ Shared01.fact34 Shared00.fact352 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic120 _ _ _ Shared01.fact27 Shared00.fact355 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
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
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h13 : Nonempty Circle := condition5
  have _h15 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic61 _ _ _ Shared01.fact45 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h18 : Nonempty Circle := condition5
  have _h19 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic61 _ _ _ Shared01.fact44 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h22 : Nonempty Circle := condition5
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic61 _ _ _ Shared01.fact46 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h26 : Nonempty Circle := condition5
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic61 _ _ _ Shared01.fact48 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h30 : Nonempty Circle := condition5
  have _h31 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic61 _ _ _ Shared01.fact41 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(DiscreteTopology (sp5)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic39 _ _ Shared01.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h37 : Nonempty Circle := condition5
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic121 _ _ _ Shared01.fact39 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h41 : Nonempty Circle := condition5
  have _h42 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6 Shared01.fact43 Shared01.fact31 Shared00.fact360 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(ContractibleSpace (sp5)) :=
  propLogic61 _ _ _ Shared01.fact12 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic121 _ _ _ Shared01.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(CompactSpace (sp5)) :=
  have _h49 : Nonempty Circle := condition5
  have _h50 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic63 _ _ _ Shared00.fact326 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(LocallyCompactSpace (sp5)) :=
  have _h53 : Nonempty Circle := condition5
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic123 _ _ _ Shared00.fact351 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(SigmaCompactSpace (sp5)) :=
  have _h57 : Nonempty Circle := condition5
  have _h58 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic63 _ _ _ Shared00.fact325 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared01.fact37 Shared00.fact353 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic61 _ _ _ Shared01.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  have _h66 : Nonempty Circle := condition5
  have _h67 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic63 _ _ _ Shared00.fact362 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic124 _ _ _ fact22 fact20 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp5)) (h2 := h2))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact25 : SecondCountableTopology (sp5) :=
  propLogic5 _ _ _ Shared01.fact18 Shared00.fact338 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic5 _ _ _ Shared01.fact9 Shared00.fact327 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : BaireSpace (sp5) :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp5)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic125 _ _ _ _ _ fact0 fact25 fact27 fact23 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h83 : Nonempty Circle := condition5
  have _h84 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic121 _ _ _ Shared01.fact40 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h87 : Nonempty Circle := condition5
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic126 _ _ _ _ _ Shared01.fact2 Shared01.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h91 : Nonempty Circle := condition5
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic120 _ _ _ Shared01.fact45 Shared00.fact356 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h95 : Nonempty Circle := condition5
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic123 _ _ _ Shared00.fact345 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h99 : Nonempty Circle := condition5
  have _h100 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic123 _ _ _ Shared00.fact344 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h103 : Nonempty Circle := condition5
  have _h104 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic123 _ _ _ Shared00.fact340 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h107 : Nonempty Circle := condition5
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic123 _ _ _ Shared00.fact339 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic5 _ _ _ Shared01.fact17 Shared00.fact335 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact40 : ¬(PreconnectedSpace (sp1)) :=
  have _h114 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition38
  have _h116 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h119 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition38
  have _h120 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact228 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact44 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic61 _ _ _ Shared02.fact235 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact46 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact242 Shared01.fact340 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact245 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact251 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact249 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared02.fact233 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact246 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic2 _ _ Shared01.fact326 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic286 _ _ _ _ _ Shared01.fact330 Shared01.fact329 Shared01.fact333 fact55 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(CompactSpace (sp1)) :=
  propLogic63 _ _ _ fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic287 _ _ _ _ Shared01.fact329 Shared01.fact333 fact55 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic63 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact241 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic105 _ _ _ Shared01.fact335 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h169 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h169
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h170 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition65
  have _h171 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact223 Shared01.fact333 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h176 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition65
  have _h177 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact225 Shared01.fact323 Shared02.fact223 Shared01.fact333 Shared02.fact229 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic121 _ _ _ Shared02.fact247 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ Shared02.fact224 Shared01.fact324 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ Shared02.fact234 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h188 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h183 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact71 fact72 h188
  exact h183
private theorem fact74 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact332 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact331 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact326 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact325 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact222 Shared01.fact319 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact225 Shared01.fact323 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(PreconnectedSpace (sp11)) :=
  have _h202 : Nonempty Circle := condition5
  have _h203 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h206 : Nonempty Circle := condition5
  have _h207 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact83 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic66 _ _ _ Shared01.fact333 fact83 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic63 _ _ _ fact84 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact87 : T1Space (sp11) :=
  propLogic60 _ _ _ Shared01.fact43 Shared01.fact339 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact45 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic13 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp11)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact44 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact46 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact48 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact41 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(DiscreteTopology (sp11)) :=
  propLogic61 _ _ _ Shared01.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact96 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  propLogic60 _ _ _ Shared01.fact29 Shared01.fact334 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(ContractibleSpace (sp11)) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact99 : ¬(CompactSpace (sp11)) :=
  propLogic63 _ _ _ fact57 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(SigmaCompactSpace (sp11)) :=
  propLogic63 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic61 _ _ _ Shared01.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic105 _ _ _ Shared01.fact335 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nontrivial Circle := by
  have h252 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h252
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h253 : Nontrivial Circle := condition104
  have _h254 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact11 Shared01.fact333 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  have _h259 : Nontrivial Circle := condition104
  have _h260 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact17 Shared01.fact323 Shared01.fact11 Shared01.fact333 fact82 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact109 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic121 _ _ _ Shared01.fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : SecondCountableTopology (sp11) :=
  propLogic60 _ _ _ Shared01.fact18 Shared01.fact324 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact111 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic61 _ _ _ Shared01.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h271 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h266 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact110 fact111 h271
  exact h266
private theorem fact113 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic63 _ _ _ Shared01.fact332 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(TopologyByExample.FiniteDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared01.fact331 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.CountableDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared01.fact326 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact116 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11)) :=
  propLogic63 _ _ _ Shared01.fact325 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic60 _ _ _ Shared01.fact9 Shared01.fact319 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic60 _ _ _ Shared01.fact17 Shared01.fact323 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic67 _ _ _ Shared01.fact333 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact121 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(Countable TopologyByExample.RSWSpace) :=
  propLogic3 _ _ Shared01.fact326 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic4 _ _ _ Shared01.fact324 fact123 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic20 _ _ _ Shared01.fact335 fact83 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact130 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic2 _ _ Shared01.fact326 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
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
  have h306 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared01.fact324 fact130 h309
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition132 : Nonempty Unit := by
  have h311 : Nonempty Unit := inferInstance
  exact h311
private theorem fact133 : ¬(PreconnectedSpace (sp7)) :=
  have _h312 : Nonempty Unit := condition132
  have _h313 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact134 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h316 : Nonempty Unit := condition132
  have _h317 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact135 : LocallyConnectedSpace (sp7) :=
  propLogic53 _ _ _ Shared02.fact152 Shared00.fact352 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact136 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact137 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic37 _ _ _ Shared00.fact347 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact138 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact139 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact356 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact140 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact360 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact141 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact361 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact363 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact143 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact358 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact144 : ¬(DiscreteTopology (sp7)) :=
  propLogic37 _ _ _ Shared00.fact346 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact357 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact146 : ¬(ContractibleSpace (sp7)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact147 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact148 : ¬(CompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact326 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact149 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact351 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact150 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact325 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact151 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic42 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact152 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic204 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nontrivial TopologyByExample.RigidRealPower := by
  have h357 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  exact h357
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h356 : Nonempty Unit := condition132
  have _h358 : Nontrivial TopologyByExample.RigidRealPower := condition153
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 Shared00.fact333 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h363 : Nonempty Unit := condition132
  have _h364 : Nontrivial TopologyByExample.RigidRealPower := condition153
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact159 Shared00.fact335 Shared02.fact162 Shared00.fact333 Shared00.fact337 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact157 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact158 : TopologyByExample.RigidSpace (sp7) :=
  have _h369 : Nonempty Unit := condition132
  have _h370 : Nontrivial TopologyByExample.RigidRealPower := condition153
  propLogic264 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 Shared00.fact333 Shared02.fact156 Shared00.fact323 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact159 : SecondCountableTopology (sp7) :=
  propLogic53 _ _ _ Shared02.fact158 Shared00.fact338 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact160 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic37 _ _ _ Shared00.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h377 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h372 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact159 fact160 h377
  exact h372
private theorem fact162 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact345 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact163 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact344 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact164 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact340 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact165 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared00.fact339 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact166 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic53 _ _ _ Shared02.fact142 Shared00.fact327 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact167 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic53 _ _ _ Shared02.fact159 Shared00.fact335 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty (ℕ → Bool) := by
  have h392 : Nonempty (ℕ → Bool) := inferInstance
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty ℕ := by
  have h395 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h395
  have h394 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h395
    exact (inferInstance))
  exact h394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h393 : Nonempty (ℕ → Bool) := condition168
  let : Nonempty (ℕ → Bool) := h393
  have h396 : Nonempty ℕ := condition169
  let : Nonempty ℕ := h396
  have h391 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty TopologyByExample.RigidSquare := by
  have h398 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h398
private theorem fact172 : ¬(PreconnectedSpace (sp3)) :=
  have _h397 : Nonempty ((ℕ → Bool) × (ℕ)) := condition170
  have _h399 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact173 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h402 : Nonempty ((ℕ → Bool) × (ℕ)) := condition170
  have _h403 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact174 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact273 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact175 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact176 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
private theorem fact177 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic63 _ _ _ fact176 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact178 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact179 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
private theorem fact180 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact182 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h420 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
private theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic30 _ _ _ fact180 fact182 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic63 _ _ _ fact183 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact185 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact186 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic63 _ _ _ fact185 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact187 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact188 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic63 _ _ _ fact187 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact189 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
private theorem fact190 : T0Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidSquare)))
private theorem fact191 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic30 _ _ _ fact190 fact187 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidSquare)))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic63 _ _ _ fact191 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact278 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact194 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ Shared03.fact253 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact195 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
private theorem fact196 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic22 _ _ _ fact195 fact185 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact197 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic63 _ _ _ fact196 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact198 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact199 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact200 : ¬(CompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact240 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact201 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
private theorem fact202 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
private theorem fact203 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact204 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic5 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact205 : LocallyCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact272 fact204 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact206 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact207 : SigmaCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact282 fact206 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact208 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact276 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
private theorem fact210 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact211 : T2Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
private theorem fact212 : T1Space TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact213 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic33 _ _ _ _ fact210 fact212 fact182 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact214 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic62 _ _ _ Shared03.fact268 fact213 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nontrivial TopologyByExample.RigidSquare := by
  have h478 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h478
private theorem fact216 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h477 : Nonempty ((ℕ → Bool) × (ℕ)) := condition170
  have _h479 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact283 fact210 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact218 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact219 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
private theorem fact220 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic12 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact221 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
private theorem fact222 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic7 _ _ _ fact189 fact182 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact223 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic104 _ _ _ fact220 fact222 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
private theorem fact224 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h496 : Nonempty ((ℕ → Bool) × (ℕ)) := condition170
  have _h497 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic253 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact280 fact221 Shared03.fact283 fact210 fact223 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact225 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact226 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic121 _ _ _ Shared03.fact277 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : SecondCountableTopology (sp3) :=
  propLogic60 _ _ _ Shared03.fact256 fact220 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact229 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic63 _ _ _ fact228 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h510 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h503 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact227 fact229 h510
  exact h503
private theorem fact231 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
private theorem fact232 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic63 _ _ _ fact231 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
private theorem fact234 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact262 fact233 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact235 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic32 _ _ _ _ fact233 fact220 fact202 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact236 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact247 fact235 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact237 : NormalSpace TopologyByExample.RigidSquare :=
  propLogic12 _ _ _ fact195 fact211 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic24 _ _ _ fact237 fact233 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact239 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact286 fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact240 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic5 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
private theorem fact241 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact242 fact240 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact242 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact280 fact221 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : ¬(PreconnectedSpace (sp6)) :=
  have _h532 : Nonempty (ℕ → Bool) := condition168
  have _h533 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic42 _ _ _ Shared03.fact49 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact244 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h536 : Nonempty (ℕ → Bool) := condition168
  have _h537 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic42 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h540 : Nonempty (ℕ → Bool) := condition168
  have _h541 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact98 fact182 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h548 : Nonempty (ℕ → Bool) := condition168
  have _h549 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic37 _ _ _ fact183 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h552 : Nonempty (ℕ → Bool) := condition168
  have _h553 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic37 _ _ _ fact185 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h556 : Nonempty (ℕ → Bool) := condition168
  have _h557 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic37 _ _ _ fact187 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h560 : Nonempty (ℕ → Bool) := condition168
  have _h561 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic37 _ _ _ fact191 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h564 : Nonempty (ℕ → Bool) := condition168
  have _h565 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : ¬(DiscreteTopology (sp6)) :=
  have _h568 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic39 _ _ Shared03.fact66 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h571 : Nonempty (ℕ → Bool) := condition168
  have _h572 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic41 _ _ _ fact196 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h575 : Nonempty (ℕ → Bool) := condition168
  have _h576 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared03.fact61 Shared03.fact67 fact185 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact256 : ¬(ContractibleSpace (sp6)) :=
  propLogic42 _ _ _ Shared03.fact52 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic38 _ _ _ Shared03.fact75 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : CompactSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact44 fact195 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact259 : LocallyCompactSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact81 fact204 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : SigmaCompactSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact96 fact206 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  have _h590 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact84 fact261 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact263 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic42 _ _ _ Shared03.fact67 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact265 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic20 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h604 : Nonempty (ℕ → Bool) := condition168
  have _h605 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 fact210 fact267 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h610 : Nonempty (ℕ → Bool) := condition168
  have _h611 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 Shared03.fact95 fact210 fact220 fact267 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h616 : Nonempty (ℕ → Bool) := condition168
  have _h617 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h621 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h620 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact220 fact228 h621
  exact h620
private theorem fact274 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h622 : Nonempty (ℕ → Bool) := condition168
  have _h623 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic200 _ _ _ _ _ fact195 fact273 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h626 : Nonempty (ℕ → Bool) := condition168
  have _h627 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic41 _ _ _ fact228 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h630 : Nonempty (ℕ → Bool) := condition168
  have _h631 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic41 _ _ _ fact231 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic100 _ _ _ _ _ _ _ _ Shared03.fact44 Shared03.fact54 fact195 fact233 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact71 fact235 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact279 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact280 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RigidSquare)))
private theorem fact281 : NormalSpace (sp6) :=
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact44 Shared03.fact91 Shared03.fact57 fact237 fact280 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact282 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic24 _ _ _ fact281 fact277 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact40 fact240 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic36 _ _ _ Shared03.fact95 fact221 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty Bool := by
  have h651 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h651
  have h650 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h651
    exact (inferInstance))
  exact h650
private theorem fact286 : ¬(PreconnectedSpace (sp8)) :=
  have _h652 : Nonempty Bool := condition285
  have _h653 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic61 _ _ _ Shared03.fact48 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h656 : Nonempty Bool := condition285
  have _h657 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic61 _ _ _ Shared03.fact50 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact288 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
private theorem fact289 : LocallyConnectedSpace (sp8) :=
  propLogic5 _ _ _ Shared02.fact117 fact288 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic120 _ _ _ Shared03.fact47 fact182 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact291 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact292 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h666 : Nonempty Bool := condition285
  have _h667 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic63 _ _ _ fact183 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact293 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h670 : Nonempty Bool := condition285
  have _h671 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic63 _ _ _ fact185 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h674 : Nonempty Bool := condition285
  have _h675 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic63 _ _ _ fact187 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h678 : Nonempty Bool := condition285
  have _h679 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic63 _ _ _ fact191 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact296 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic278 _ _ _ _ _ fact195 fact211 fact296 fact266 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact298 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h686 : Nonempty Bool := condition285
  have _h687 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic63 _ _ _ fact297 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact299 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
private theorem fact300 : ¬(DiscreteTopology (sp8)) :=
  have _h692 : Nonempty Bool := condition285
  propLogic39 _ _ fact299 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact301 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h695 : Nonempty Bool := condition285
  have _h696 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic123 _ _ _ fact196 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact302 : SigmaCompactSpace (sp8) :=
  propLogic5 _ _ _ Shared02.fact129 fact206 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact303 : RegularSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact90 fact202 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact304 : T1Space (sp8) :=
  propLogic5 _ _ _ Shared03.fact60 fact212 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact305 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  have _h706 : Nonempty Bool := condition285
  have _h707 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic123 _ _ _ fact231 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact306 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic113 _ _ _ _ _ fact302 fact303 fact304 fact305 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp8)))
private theorem fact307 : ¬(ContractibleSpace (sp8)) :=
  propLogic61 _ _ _ Shared02.fact101 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact308 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic121 _ _ _ Shared03.fact74 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact309 : CompactSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact43 fact195 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact310 : LocallyCompactSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact80 fact204 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic62 _ _ _ Shared02.fact122 fact261 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic63 _ _ _ fact213 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h723 : Nonempty Bool := condition285
  have _h724 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic243 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact86 fact210 fact267 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact315 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h729 : Nonempty Bool := condition285
  have _h730 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic244 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact86 Shared03.fact94 fact210 fact220 fact267 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h735 : Nonempty Bool := condition285
  have _h736 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic121 _ _ _ Shared02.fact126 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact318 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h739 : Nonempty Bool := condition285
  have _h740 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic245 _ _ _ _ _ fact195 fact273 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact319 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h743 : Nonempty Bool := condition285
  have _h744 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic123 _ _ _ fact228 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact320 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic260 _ _ _ _ _ _ _ _ Shared03.fact38 fact233 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact321 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic5 _ _ _ Shared02.fact105 fact235 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact322 : NormalSpace (sp8) :=
  have _h752 : Nonempty Bool := condition285
  propLogic216 _ _ _ Shared03.fact38 fact237 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic24 _ _ _ fact322 fact320 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp8)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact39 fact240 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact325 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic5 _ _ _ Shared03.fact94 fact221 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact326 : ¬(PreconnectedSpace (sp9)) :=
  have _h760 : Nonempty Bool := condition285
  have _h761 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact327 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h764 : Nonempty Bool := condition285
  have _h765 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact328 : LocallyConnectedSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact117 fact288 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact329 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact330 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic63 _ _ _ fact176 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact331 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact332 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ fact183 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact333 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic63 _ _ _ fact185 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact334 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic63 _ _ _ fact187 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic63 _ _ _ fact191 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact336 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic63 _ _ _ fact297 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact337 : ¬(DiscreteTopology (sp9)) :=
  propLogic63 _ _ _ fact299 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact338 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic63 _ _ _ fact196 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact339 : ¬(ContractibleSpace (sp9)) :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact340 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact341 : CompactSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact43 fact195 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact342 : LocallyCompactSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact80 fact204 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact343 : SigmaCompactSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact129 fact206 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact344 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact345 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic173 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact346 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h804 : Nonempty Bool := condition285
  have _h805 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact86 fact210 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact347 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact348 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h810 : Nonempty Bool := condition285
  have _h811 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic253 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact94 fact221 Shared03.fact86 fact210 fact223 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact349 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact350 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic121 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact351 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic131 _ _ _ _ _ Shared03.fact43 fact195 fact273 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact352 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic63 _ _ _ fact228 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact353 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic63 _ _ _ fact231 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact354 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact107 fact233 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact355 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact105 fact235 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact356 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic60 _ _ _ Shared02.fact135 fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact39 fact240 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact358 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic60 _ _ _ Shared03.fact94 fact221 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact359 : TopologyByExample.PathPreconnectedSpace (sp4) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact360 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact361 : TopologyByExample.CWComplexSpace (sp4) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact362 : LocallyConnectedSpace (sp4) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp4)))
private theorem fact363 : TopologicalSpace.MetrizableSpace (sp4) := TopologyByExample.Sphere.metrizableSpace
private theorem fact364 : T2Space (sp4) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp4)))
private theorem fact365 : ¬(TopologyByExample.AsphericalSpace (sp4)) := TopologyByExample.CWManifolds.sphere_not_aspherical
private theorem fact366 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (sp4)))
private theorem fact367 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ _ fact364 fact366 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact368 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact369 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact370 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp4)))
private theorem fact371 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty (sp4) := by
  have h851 : Nonempty (sp4) := TopologyByExample.Sphere.nonempty
  exact h851
private theorem fact373 : ¬(IndiscreteTopology (sp4)) :=
  have _h852 : Nonempty (sp4) := condition372
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp4)))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic50 _ _ _ fact360 fact373 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact375 : TopologyByExample.LocallyArcConnectedSpace (sp4) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact376 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact377 : ¬(DiscreteTopology (sp4)) :=
  propLogic3 _ _ fact376 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp4)))
private theorem fact378 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic9 _ _ _ fact375 fact377 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp4)))
private theorem fact379 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact380 : CompactSpace (sp4) := TopologyByExample.Sphere.compactSpace
private theorem fact381 : SigmaCompactSpace (sp4) :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp4)))
private theorem fact382 : RegularSpace (sp4) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp4)))
private theorem fact383 : T1Space (sp4) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp4)))
private theorem fact384 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact385 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic113 _ _ _ _ _ fact381 fact382 fact383 fact384 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact386 : ¬(ContractibleSpace (sp4)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact387 : ¬(TopologyByExample.FixedPointProperty (sp4)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact388 : LocallyCompactSpace (sp4) :=
  propLogic24 _ _ _ fact361 fact380 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp4)))
private theorem fact389 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact390 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  have _h874 : Nonempty (sp4) := condition372
  propLogic6 _ _ fact389 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (sp4)))
private theorem fact391 : TopologyByExample.BihomogeneousSpace (sp4) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact392 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact393 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic4 _ _ _ fact392 fact377 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp4)))
private theorem fact394 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact395 : ¬(TopologyByExample.RigidSpace (sp4)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact396 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp4)))
private theorem fact397 : TopologyByExample.FiniteDimensionalSpace (sp4) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact398 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic24 _ _ _ fact361 fact380 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp4)))
private theorem fact399 : SecondCountableTopology (sp4) :=
  propLogic12 _ _ _ fact363 fact398 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (sp4)))
private theorem fact400 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic32 _ _ _ _ fact397 fact399 fact382 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp4)))
private theorem fact401 : NormalSpace (sp4) :=
  propLogic12 _ _ _ fact380 fact364 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (sp4)))
private theorem fact402 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic24 _ _ _ fact401 fact397 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic5 _ _ _ fact363 fact389 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp4)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic104 _ _ _ fact211 fact196 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic3 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact406 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact407 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic7 _ _ _ fact406 fact182 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact408 : ¬(PreconnectedSpace (sp10)) :=
  have _h903 : Nonempty Unit := condition132
  have _h904 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact409 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h907 : Nonempty Unit := condition132
  have _h908 : Nonempty TopologyByExample.RigidSquare := condition171
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact410 : LocallyConnectedSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact152 fact288 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact411 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact412 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic37 _ _ _ fact176 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact413 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact414 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic37 _ _ _ fact183 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact415 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic37 _ _ _ fact185 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact416 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic37 _ _ _ fact187 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic37 _ _ _ fact191 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact418 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic37 _ _ _ fact297 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact419 : ¬(DiscreteTopology (sp10)) :=
  propLogic37 _ _ _ fact299 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact420 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic37 _ _ _ fact196 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact421 : ¬(ContractibleSpace (sp10)) :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact422 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact423 : CompactSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact139 fact195 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact424 : LocallyCompactSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact151 fact204 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact425 : SigmaCompactSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact160 fact206 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact426 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic42 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact427 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic204 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact428 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h947 : Nonempty Unit := condition132
  have _h948 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 fact210 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact429 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact430 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h953 : Nonempty Unit := condition132
  have _h954 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact159 fact221 Shared02.fact162 fact210 fact223 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact431 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact432 : TopologyByExample.RigidSpace (sp10) :=
  have _h959 : Nonempty Unit := condition132
  have _h960 : Nontrivial TopologyByExample.RigidSquare := condition215
  propLogic264 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 fact210 Shared02.fact156 fact189 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact433 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared02.fact139 fact195 fact273 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact434 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic37 _ _ _ fact228 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact435 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic37 _ _ _ fact231 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact436 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact147 fact233 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact437 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact144 fact235 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact438 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact163 fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact439 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact142 fact240 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact440 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic53 _ _ _ Shared02.fact159 fact221 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact441 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact442 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact443 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact444 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact445 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact446 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact448 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact449 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact450 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact447 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact451 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact452 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact453 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic50 _ _ _ fact441 fact452 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact454 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic85 _ _ _ fact445 fact453 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact455 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact456 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact457 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact447 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact458 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact459 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact460 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact461 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact462 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact463 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact464 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact465 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic288 _ _ _ _ _ fact446 fact464 fact463 fact460 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact466 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact467 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact468 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic33 _ _ _ _ fact441 fact466 fact467 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact469 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact470 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact469 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact471 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact472 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic24 _ _ _ fact445 fact471 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact473 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic12 _ _ _ fact445 fact472 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact474 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic30 _ _ _ fact441 fact469 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact475 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic104 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact476 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic3 _ _ fact470 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact477 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h1031 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h1030 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic85 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact441 fact443 h1031
  exact h1030
private theorem fact479 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact480 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact481 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic31 _ _ _ _ _ fact463 fact480 fact466 fact458 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact482 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact483 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic32 _ _ _ _ fact482 fact473 fact480 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact484 : ParacompactSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact485 : NormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ fact484 fact446 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact486 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic24 _ _ _ fact485 fact482 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty unitInterval := by
  have h1050 : Nonempty unitInterval := inferInstance
  exact h1050
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty (unitInterval ⊕ unitInterval) := by
  have h1051 : Nonempty unitInterval := condition487
  let : Nonempty unitInterval := h1051
  have h1049 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  exact h1049
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition489 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := by
  have h1052 : Nonempty (unitInterval ⊕ unitInterval) := condition488
  let : Nonempty (unitInterval ⊕ unitInterval) := h1052
  have h1048 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
  exact h1048
private theorem fact490 : ¬(PreconnectedSpace (sp2)) :=
  have _h1047 : Nonempty (ℕ → Bool) := condition168
  have _h1053 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition489
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact491 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h1056 : Nonempty (ℕ → Bool) := condition168
  have _h1057 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition489
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact492 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact493 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact494 : T1Space ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact485 Shared02.fact462 («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact495 : T1Space (sp2) :=
  propLogic156 _ _ _ Shared03.fact61 fact494 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact496 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact492 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact497 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic157 _ _ _ fact496 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact498 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic13 _ _ _ fact495 fact497 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact499 : ¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact487 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact500 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic157 _ _ _ fact499 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact501 : ¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact494 («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact502 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic157 _ _ _ fact501 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact503 : ¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact501 («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic157 _ _ _ fact503 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact505 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact506 : ¬(DiscreteTopology (sp2)) :=
  propLogic155 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact507 : ¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact479 («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact508 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic157 _ _ _ fact507 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact509 : TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact459 Shared02.fact460 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact510 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic156 _ _ _ Shared03.fact76 fact509 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact511 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact512 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact513 : CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact445 Shared02.fact444 («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact514 : CompactSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact44 fact513 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact515 : LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact472 Shared02.fact467 («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact516 : LocallyCompactSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact81 fact515 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact517 : SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact484 Shared02.fact479 («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact518 : SigmaCompactSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact96 fact517 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact519 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact520 : ¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic43 _ _ _ Shared01.fact467 Shared02.fact464 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact521 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic206 _ _ _ Shared03.fact67 fact520 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact522 : LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact474 Shared02.fact468 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact523 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h1122 : Nonempty (ℕ → Bool) := condition168
  have _h1123 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := condition489
  propLogic140 _ _ _ Shared03.fact82 fact522 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact524 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact523 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact525 : SecondCountableTopology (unitInterval ⊕ unitInterval) :=
  propLogic91 _ _ Shared02.fact477 Shared02.fact477 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact526 : SecondCountableTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ fact525 Shared02.fact477 («conditional_rule.sum-second-countable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact527 : SecondCountableTopology (sp2) :=
  propLogic156 _ _ _ Shared03.fact57 fact526 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact528 : ¬(TopologyByExample.OpenOrbitsSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic42 _ _ _ Shared01.fact477 («conditional_rule.sum-open-orbits» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact529 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic157 _ _ _ fact528 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact530 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic104 _ _ _ fact527 fact529 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact531 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact532 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic160 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1145 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h1144 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := propLogic161 (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared01.fact445 Shared02.fact444 Shared01.fact469 Shared02.fact448 h1145
    exact h1144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1146 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (unitInterval ⊕ unitInterval) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)))
    have h1143 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic178 (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact44 fact513 Shared03.fact45 fact533 h1146
    exact h1143
private theorem fact535 : TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact455 Shared02.fact454 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact536 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic156 _ _ _ Shared03.fact70 fact535 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact537 : TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact454 Shared02.fact457 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact538 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact72 fact537 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact539 : TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact457 Shared02.fact459 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact540 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact73 fact539 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact541 : TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact452 Shared02.fact455 («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact542 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact71 fact541 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact543 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact498 Shared02.fact484 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact544 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact106 fact543 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact545 : TopologicalSpace.IsCompletelyMetrizableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact449 Shared02.fact447 («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact546 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact40 fact545 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact547 : TopologicalSpace.SeparableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogic53 _ _ _ Shared01.fact482 Shared02.fact478 («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact548 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact95 fact547 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition549 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h1176 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1176
private theorem fact550 : ¬(PreconnectedSpace (sp0)) :=
  have _h1177 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition549
  have _h1178 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact551 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1181 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition549
  have _h1182 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact552 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact553 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact554 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact553 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact555 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact15 Shared01.fact340 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact556 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact557 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact558 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact559 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact560 : ¬(DiscreteTopology (sp0)) :=
  propLogic42 _ _ _ Shared03.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact561 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact562 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic53 _ _ _ Shared03.fact17 Shared01.fact334 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact563 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact551 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact564 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact550 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact565 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact566 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic37 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact567 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic37 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact568 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared03.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact569 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic56 _ _ _ Shared01.fact335 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition570 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h1221 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1221
private theorem fact571 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1222 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition570
  have _h1223 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact8 Shared01.fact333 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact572 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact573 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1228 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition570
  have _h1229 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact10 Shared01.fact323 Shared03.fact8 Shared01.fact333 Shared03.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact574 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact572 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact575 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact338 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact576 : SecondCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared03.fact9 Shared01.fact324 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact577 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic42 _ _ _ Shared03.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1240 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1235 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact576 fact577 h1240
  exact h1235
private theorem fact579 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact332 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact580 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact331 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact581 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact326 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact582 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic37 _ _ _ Shared01.fact325 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact583 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact7 Shared01.fact319 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact584 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic53 _ _ _ Shared03.fact10 Shared01.fact323 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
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
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact40, fact41, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact44, fact53, fact54, fact58, fact61, fact62, fact63, fact64, fact66, fact67, fact68, fact69, fact70, fact73, fact72, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact44) (dec_false fact53) (dec_false fact54) (dec_false fact58) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact73) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact78, fact79⟩, realises25⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact80, fact81, fact85, fact86, fact89, fact88, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact107, fact108, fact109, fact112, fact111, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact80) (dec_false fact81) (dec_false fact85) (dec_false fact86) (dec_false fact89) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact117, fact118⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact119, fact120, fact84, fact121, fact122, Shared01.fact340, Shared01.fact333, Shared01.fact328, fact55, fact124, fact83, Shared01.fact337, Shared01.fact334, fact125, fact126, fact57, fact60, fact56, Shared01.fact336, Shared01.fact335, fact127, fact128, fact82, fact129, Shared01.fact338, fact131, fact130, Shared01.fact332, Shared01.fact331, Shared01.fact326, Shared01.fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact119) (dec_false fact120) (dec_false fact84) (dec_false fact121) (dec_false fact122) (dec_true Shared01.fact340) (dec_true Shared01.fact333) (dec_true Shared01.fact328) (dec_false fact55) (dec_false fact124) (dec_false fact83) (dec_true Shared01.fact337) (dec_true Shared01.fact334) (dec_false fact125) (dec_false fact126) (dec_false fact57) (dec_false fact60) (dec_false fact56) (dec_false Shared01.fact336) (dec_true Shared01.fact335) (dec_false fact127) (dec_false fact128) (dec_false fact82) (dec_false fact129) (dec_false Shared01.fact338) (dec_false fact131) (dec_false fact130) (dec_false Shared01.fact332) (dec_false Shared01.fact331) (dec_false Shared01.fact326) (dec_false Shared01.fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared01.fact319, Shared01.fact323⟩, realises28⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨fact133, fact134, fact135, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact137, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact157, fact158, fact161, fact160, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact137) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact161) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact166, fact167⟩, realises51⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact172, fact173, fact174, fact175, fact178, fact184, fact186, fact188, fact192, fact193, fact194, fact197, fact177, fact198, fact199, fact200, fact205, fact207, fact208, fact214, fact216, fact217, fact224, fact225, fact226, fact230, fact229, fact232, fact234, fact236, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact178) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact177) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact205) (dec_true fact207) (dec_false fact208) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact230) (dec_false fact229) (dec_false fact232) (dec_true fact234) (dec_true fact236) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact241, fact242⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact262, fact263, fact268, fact269, fact270, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_false fact262) (dec_false fact263) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact283, fact284⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact286, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact298, fact300, fact301, fact306, fact307, fact308, fact309, fact310, fact302, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact305, fact320, fact321, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact286) (dec_false fact287) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact302) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact305) (dec_true fact320) (dec_true fact321) (dec_true fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact324, fact325⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact326, fact327, fact328, fact329, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact330, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact330) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact357, fact358⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact360, fact359, fact362, fact367, fact368, fact366, fact369, fact370, fact374, fact378, fact377, fact379, fact385, fact386, fact387, fact380, fact388, fact381, fact390, fact393, fact392, fact391, fact394, fact371, fact395, fact376, fact396, fact384, fact397, fact400, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact360) (dec_true fact359) (dec_true fact362) (dec_false fact367) (dec_false fact368) (dec_false fact366) (dec_false fact369) (dec_false fact370) (dec_false fact374) (dec_false fact378) (dec_false fact377) (dec_false fact379) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact380) (dec_true fact388) (dec_true fact381) (dec_false fact390) (dec_false fact393) (dec_true fact392) (dec_true fact391) (dec_true fact394) (dec_false fact371) (dec_false fact395) (dec_false fact376) (dec_false fact396) (dec_false fact384) (dec_true fact397) (dec_true fact400) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact403, fact398⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨fact210, fact180, fact288, fact404, fact181, fact183, fact185, fact187, fact191, fact297, fact299, fact196, fact176, fact179, fact209, fact195, fact204, fact206, fact261, fact213, fact267, fact405, fact223, fact407, fact189, fact273, fact228, fact231, fact233, fact235, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true fact210) (dec_true fact180) (dec_true fact288) (dec_false fact404) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact191) (dec_false fact297) (dec_false fact299) (dec_false fact196) (dec_false fact176) (dec_true fact179) (dec_true fact209) (dec_true fact195) (dec_true fact204) (dec_true fact206) (dec_false fact261) (dec_false fact213) (dec_false fact267) (dec_false fact405) (dec_false fact223) (dec_false fact407) (dec_true fact189) (dec_false fact273) (dec_false fact228) (dec_false fact231) (dec_true fact233) (dec_true fact235) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨fact240, fact221⟩, realises100⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact408, fact409, fact410, fact411, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact412, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact412) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_true fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact439, fact440⟩, realises101⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact441, fact442, fact443, fact448, fact449, fact447, fact450, fact451, fact453, fact454, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact465, fact468, fact469, fact470, fact475, fact476, fact477, fact478, fact479, fact481, fact482, fact483, fact486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact448) (dec_false fact449) (dec_false fact447) (dec_false fact450) (dec_false fact451) (dec_false fact453) (dec_false fact454) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact465) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact481) (dec_true fact482) (dec_true fact483) (dec_true fact486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact444, fact472⟩, realises110⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨fact490, fact491, fact492, fact493, fact498, fact497, fact500, fact502, fact504, fact505, fact506, fact508, fact510, fact511, fact512, fact514, fact516, fact518, fact519, fact521, fact523, fact524, fact530, fact531, fact532, fact534, fact536, fact538, fact540, fact542, fact544⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact498) (dec_false fact497) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact508) (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_false fact519) (dec_false fact521) (dec_false fact523) (dec_false fact524) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact534) (dec_true fact536) (dec_true fact538) (dec_true fact540) (dec_true fact542) (dec_true fact544)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨fact546, fact548⟩, realises163⟩
-- 0000010000001000000100000000000: sum(arcless-hereditarily-decomposable-continuum, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact571, fact572, fact573, fact574, fact575, fact578, fact577, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact578) (dec_false fact577) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact583, fact584⟩, realises203⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
