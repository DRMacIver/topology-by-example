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
public import TopologyByExample.Spaces.FiniteRSW
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRSWSum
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
private noncomputable abbrev sp2 := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)
private noncomputable abbrev sp3 := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)
private noncomputable abbrev sp4 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp5 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev sp6 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp7 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp8 := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp9 := (Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev sp10 := (Bool) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp11 := (Unit) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev sp12 := (Circle) ⊕ (TopologyByExample.RSWSpace)
private theorem fact0 : PreconnectedSpace (sp6) :=
  propLogic9 _ _ _ Shared02.fact8 Shared02.fact453 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic9 _ _ _ Shared02.fact7 Shared02.fact452 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp6) :=
  propLogic9 _ _ _ Shared02.fact34 Shared02.fact466 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic134 _ _ _ Shared02.fact27 Shared02.fact470 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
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
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h13 : Nonempty Circle := condition5
  have _h15 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h18 : Nonempty Circle := condition5
  have _h19 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h22 : Nonempty Circle := condition5
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h26 : Nonempty Circle := condition5
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h30 : Nonempty Circle := condition5
  have _h31 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(DiscreteTopology (sp6)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic52 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h37 : Nonempty Circle := condition5
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic135 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h41 : Nonempty Circle := condition5
  have _h42 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact464 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(ContractibleSpace (sp6)) :=
  propLogic81 _ _ _ Shared02.fact9 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic135 _ _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(CompactSpace (sp6)) :=
  have _h49 : Nonempty Circle := condition5
  have _h50 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic83 _ _ _ Shared02.fact446 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(LocallyCompactSpace (sp6)) :=
  have _h53 : Nonempty Circle := condition5
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact465 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(SigmaCompactSpace (sp6)) :=
  have _h57 : Nonempty Circle := condition5
  have _h58 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic83 _ _ _ Shared02.fact445 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic82 _ _ _ Shared02.fact37 Shared02.fact467 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic81 _ _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h66 : Nonempty Circle := condition5
  have _h67 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic83 _ _ _ Shared02.fact472 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic136 _ _ _ fact22 fact20 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact25 : SecondCountableTopology (sp6) :=
  propLogic9 _ _ _ Shared02.fact15 Shared02.fact455 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic9 _ _ _ Shared02.fact6 Shared02.fact447 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : BaireSpace (sp6) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp6)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ _ _ fact0 fact25 fact27 fact23 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h83 : Nonempty Circle := condition5
  have _h84 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h87 : Nonempty Circle := condition5
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic137 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h91 : Nonempty Circle := condition5
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic134 _ _ _ Shared02.fact44 Shared02.fact471 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h95 : Nonempty Circle := condition5
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact462 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have _h99 : Nonempty Circle := condition5
  have _h100 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact461 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have _h103 : Nonempty Circle := condition5
  have _h104 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact457 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have _h107 : Nonempty Circle := condition5
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic132 _ _ _ Shared02.fact456 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic9 _ _ _ Shared02.fact14 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h119 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition38
  have _h120 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact424 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact44 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic81 _ _ _ Shared03.fact95 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact45 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact46 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic79 _ _ _ Shared03.fact107 Shared02.fact272 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact96 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact398 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact400 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact396 («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact51 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ Shared03.fact425 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact52 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact430 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact54 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared02.fact243 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact56 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) :=
  propLogic300 _ _ _ _ _ Shared02.fact250 Shared02.fact249 Shared02.fact259 fact55 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact57 : ¬(CompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact58 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact59 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic301 _ _ _ _ Shared02.fact249 Shared02.fact259 fact55 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact60 : ¬(LocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RSWSpace)))
private theorem fact61 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact62 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact391 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic105 _ _ _ Shared01.fact428 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h169 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h169
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h170 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition65
  have _h171 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact369 Shared02.fact259 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h176 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition65
  have _h177 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact104 Shared02.fact238 Shared02.fact369 Shared02.fact259 Shared02.fact379 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic135 _ _ _ Shared02.fact394 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact71 : SecondCountableTopology (sp1) :=
  propLogic79 _ _ _ Shared03.fact86 Shared02.fact239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact72 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic81 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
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
  have h183 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact71 fact72 h188
  exact h183
private theorem fact74 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact252 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact251 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact76 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact243 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact77 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact78 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ Shared03.fact81 Shared02.fact234 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact79 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ Shared03.fact104 Shared02.fact238 («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact80 : ¬(PreconnectedSpace (sp12)) :=
  have _h202 : Nonempty Circle := condition5
  have _h203 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h206 : Nonempty Circle := condition5
  have _h207 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem fact83 : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact84 : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic50 _ _ _ Shared02.fact259 fact83 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact85 : ¬(LocallyConnectedSpace (sp12)) :=
  propLogic83 _ _ _ fact84 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact87 : T1Space (sp12) :=
  propLogic79 _ _ _ Shared02.fact42 Shared02.fact267 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic0 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp12)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact94 : ¬(DiscreteTopology (sp12)) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact96 : TopologyByExample.HasCountableDispersionSet (sp12) :=
  propLogic79 _ _ _ Shared02.fact29 Shared01.fact427 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact97 : ¬(ContractibleSpace (sp12)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact99 : ¬(CompactSpace (sp12)) :=
  propLogic83 _ _ _ fact57 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact100 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic83 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact101 : ¬(SigmaCompactSpace (sp12)) :=
  propLogic83 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic105 _ _ _ Shared01.fact428 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nontrivial Circle := by
  have h252 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h252
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h253 : Nontrivial Circle := condition104
  have _h254 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared02.fact259 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  have _h259 : Nontrivial Circle := condition104
  have _h260 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact14 Shared02.fact238 Shared02.fact8 Shared02.fact259 fact82 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact109 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact110 : SecondCountableTopology (sp12) :=
  propLogic79 _ _ _ Shared02.fact15 Shared02.fact239 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact111 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h271 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h266 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact110 fact111 h271
  exact h266
private theorem fact113 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) :=
  propLogic83 _ _ _ Shared02.fact252 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact114 : ¬(TopologyByExample.FiniteDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared02.fact251 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact115 : ¬(TopologyByExample.CountableDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared02.fact243 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact116 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12)) :=
  propLogic83 _ _ _ Shared02.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact6 Shared02.fact234 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact118 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact14 Shared02.fact238 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact119 : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic124 _ _ _ Shared02.fact259 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact120 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact121 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact122 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem fact123 : ¬(Countable TopologyByExample.RSWSpace) :=
  propLogic6 _ _ Shared02.fact243 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem fact124 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogic22 _ _ _ Shared02.fact239 fact123 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RSWSpace)))
private theorem fact125 : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact126 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic12 _ _ _ Shared01.fact428 fact83 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem fact130 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogic5 _ _ Shared02.fact243 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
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
  have h306 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.RSWSpace) Shared02.fact239 fact130 h309
  exact h306
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic246 _ _ _ _ Shared02.fact447 Shared02.fact454 Shared02.fact464 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ Shared02.fact464 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact134 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ Shared02.fact464 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact135 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
private theorem fact136 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
private theorem fact137 : T0Space TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
private theorem fact138 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic35 _ _ _ fact137 fact135 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ Shared02.fact455 Shared02.fact445 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact140 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ Shared02.fact454 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
private theorem fact141 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ Shared02.fact445 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact142 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic78 _ _ _ fact140 fact141 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
private theorem fact143 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ Shared02.fact471 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
private theorem fact144 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared02.fact459 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact145 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic33 _ _ _ _ Shared02.fact453 fact144 Shared02.fact470 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic87 _ _ _ fact136 Shared02.fact470 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact148 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic293 _ _ _ _ Shared02.fact454 fact148 fact141 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
private theorem fact150 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic281 _ _ _ fact136 Shared02.fact470 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic87 _ _ _ fact150 Shared02.fact470 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ Shared02.fact464 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h351 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h348 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared02.fact455 fact152 h351
  exact h348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition154 : Nonempty Unit := by
  have h353 : Nonempty Unit := inferInstance
  exact h353
private theorem fact155 : ¬(PreconnectedSpace (sp8)) :=
  have _h354 : Nonempty Unit := condition154
  have _h355 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h358 : Nonempty Unit := condition154
  have _h359 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact157 : LocallyConnectedSpace (sp8) :=
  propLogic103 _ _ _ Shared00.fact278 Shared02.fact466 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact158 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact159 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic69 _ _ _ Shared02.fact464 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact160 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact159 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact161 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact471 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact162 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ fact134 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact163 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ _ fact135 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact165 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic69 _ _ _ fact139 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact166 : ¬(DiscreteTopology (sp8)) :=
  propLogic69 _ _ _ fact142 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic69 _ _ _ fact143 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact168 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact170 : ¬(CompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact446 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact171 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact465 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact172 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact445 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact174 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic68 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition175 : Nontrivial TopologyByExample.RigidRealPower := by
  have h399 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  exact h399
private theorem fact176 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h398 : Nonempty Unit := condition154
  have _h400 : Nontrivial TopologyByExample.RigidRealPower := condition175
  propLogic268 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 Shared02.fact453 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact177 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h405 : Nonempty Unit := condition154
  have _h406 : Nontrivial TopologyByExample.RigidRealPower := condition175
  propLogic269 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact286 Shared02.fact454 Shared00.fact289 Shared02.fact453 fact149 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact180 : TopologyByExample.RigidSpace (sp8) :=
  have _h411 : Nonempty Unit := condition154
  have _h412 : Nontrivial TopologyByExample.RigidRealPower := condition175
  propLogic282 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 Shared02.fact453 Shared00.fact282 fact136 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact181 : SecondCountableTopology (sp8) :=
  propLogic103 _ _ _ Shared00.fact285 Shared02.fact455 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact182 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic69 _ _ _ fact152 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h419 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h414 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact181 fact182 h419
  exact h414
private theorem fact184 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact462 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact185 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact461 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact186 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact457 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact187 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared02.fact456 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic103 _ _ _ Shared00.fact268 Shared02.fact447 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact189 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic103 _ _ _ Shared00.fact286 Shared02.fact454 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty (ℕ → Bool) := by
  have h434 : Nonempty (ℕ → Bool) := inferInstance
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty ℕ := by
  have h437 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h437
  have h436 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h437
    exact (inferInstance))
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h435 : Nonempty (ℕ → Bool) := condition190
  let : Nonempty (ℕ → Bool) := h435
  have h438 : Nonempty ℕ := condition191
  let : Nonempty ℕ := h438
  have h433 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.RigidSquare := by
  have h440 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h440
private theorem fact194 : ¬(PreconnectedSpace (sp4)) :=
  have _h439 : Nonempty ((ℕ → Bool) × (ℕ)) := condition192
  have _h441 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact195 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h444 : Nonempty ((ℕ → Bool) × (ℕ)) := condition192
  have _h445 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact196 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic81 _ _ _ Shared01.fact351 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact197 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact198 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
private theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic83 _ _ _ fact198 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact200 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact199 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact201 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
private theorem fact202 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact203 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact204 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h462 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
private theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic35 _ _ _ fact202 fact204 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact206 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact207 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact208 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic83 _ _ _ fact207 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact209 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact210 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic83 _ _ _ fact209 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact211 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
private theorem fact212 : T0Space TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidSquare)))
private theorem fact213 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic35 _ _ _ fact212 fact209 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidSquare)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic83 _ _ _ fact213 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact215 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic81 _ _ _ Shared01.fact359 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact216 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ Shared01.fact329 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact217 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
private theorem fact218 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic20 _ _ _ fact217 fact207 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
private theorem fact219 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic83 _ _ _ fact218 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact220 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact221 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact222 : ¬(CompactSpace (sp4)) :=
  propLogic81 _ _ _ Shared01.fact308 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact223 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
private theorem fact224 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
private theorem fact225 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact226 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic9 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact227 : LocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact349 fact226 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact229 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact364 fact228 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic81 _ _ _ Shared01.fact355 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact231 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
private theorem fact232 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact233 : T2Space TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
private theorem fact234 : T1Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact235 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare) :=
  propLogic33 _ _ _ _ fact232 fact234 fact204 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic82 _ _ _ Shared01.fact344 fact235 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nontrivial TopologyByExample.RigidSquare := by
  have h520 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h520
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h519 : Nonempty ((ℕ → Bool) × (ℕ)) := condition192
  have _h521 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact366 fact232 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact240 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact241 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
private theorem fact242 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic8 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact243 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
private theorem fact244 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic87 _ _ _ fact211 fact204 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic117 _ _ _ fact242 fact244 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
private theorem fact246 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h538 : Nonempty ((ℕ → Bool) × (ℕ)) := condition192
  have _h539 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic270 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact361 fact243 Shared01.fact366 fact232 fact245 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact248 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic135 _ _ _ Shared01.fact357 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact249 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared01.fact332 fact242 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact251 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic83 _ _ _ fact250 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h552 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h545 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact249 fact251 h552
  exact h545
private theorem fact253 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
private theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic83 _ _ _ fact253 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
private theorem fact256 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact336 fact255 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic80 _ _ _ _ fact255 fact242 fact224 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact258 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact320 fact257 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact259 : NormalSpace TopologyByExample.RigidSquare :=
  propLogic8 _ _ _ fact217 fact233 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact260 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic31 _ _ _ fact259 fact255 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
private theorem fact261 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact372 fact260 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic9 _ _ _ fact223 fact225 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
private theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact311 fact262 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact264 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact361 fact243 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact265 : ¬(PreconnectedSpace (sp7)) :=
  have _h574 : Nonempty (ℕ → Bool) := condition190
  have _h575 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic59 _ _ _ Shared00.fact74 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact266 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h578 : Nonempty (ℕ → Bool) := condition190
  have _h579 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic59 _ _ _ Shared00.fact106 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact267 : ¬(LocallyConnectedSpace (sp7)) :=
  have _h582 : Nonempty (ℕ → Bool) := condition190
  have _h583 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact268 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic150 _ _ _ Shared00.fact125 fact204 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact269 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact270 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h590 : Nonempty (ℕ → Bool) := condition190
  have _h591 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic69 _ _ _ fact205 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact271 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h594 : Nonempty (ℕ → Bool) := condition190
  have _h595 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic69 _ _ _ fact207 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact272 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h598 : Nonempty (ℕ → Bool) := condition190
  have _h599 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic69 _ _ _ fact209 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h602 : Nonempty (ℕ → Bool) := condition190
  have _h603 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic69 _ _ _ fact213 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact274 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h606 : Nonempty (ℕ → Bool) := condition190
  have _h607 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact275 : ¬(DiscreteTopology (sp7)) :=
  have _h610 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic52 _ _ Shared03.fact263 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact276 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h613 : Nonempty (ℕ → Bool) := condition190
  have _h614 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic63 _ _ _ fact218 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact277 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  have _h617 : Nonempty (ℕ → Bool) := condition190
  have _h618 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic63 _ _ _ fact198 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact278 : ¬(ContractibleSpace (sp7)) :=
  propLogic59 _ _ _ Shared00.fact77 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact279 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact280 : CompactSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact241 fact217 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact281 : LocallyCompactSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact281 fact226 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact282 : SigmaCompactSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact296 fact228 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact283 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare) :=
  have _h632 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic25 _ _ fact225 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact284 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic72 _ _ _ Shared03.fact405 fact283 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic59 _ _ _ Shared03.fact275 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact286 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact287 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact288 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic12 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h646 : Nonempty (ℕ → Bool) := condition190
  have _h647 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact250 fact232 fact289 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h652 : Nonempty (ℕ → Bool) := condition190
  have _h653 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact250 Shared03.fact253 fact232 fact242 fact289 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h658 : Nonempty (ℕ → Bool) := condition190
  have _h659 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h663 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h662 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact242 fact250 h663
  exact h662
private theorem fact296 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h664 : Nonempty (ℕ → Bool) := condition190
  have _h665 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic131 _ _ _ _ _ fact217 fact295 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact297 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h668 : Nonempty (ℕ → Bool) := condition190
  have _h669 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic63 _ _ _ fact250 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact298 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  have _h672 : Nonempty (ℕ → Bool) := condition190
  have _h673 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic63 _ _ _ fact253 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact299 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic129 _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact260 fact217 fact255 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact300 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact257 fact257 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact301 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
private theorem fact302 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RigidSquare)))
private theorem fact303 : NormalSpace (sp7) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact241 Shared03.fact288 Shared03.fact289 fact259 fact302 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic31 _ _ _ fact303 fact299 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact245 fact262 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact306 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic56 _ _ _ Shared03.fact253 fact243 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition307 : Nonempty Bool := by
  have h693 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h693
  have h692 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h693
    exact (inferInstance))
  exact h692
private theorem fact308 : ¬(PreconnectedSpace (sp9)) :=
  have _h694 : Nonempty Bool := condition307
  have _h695 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic81 _ _ _ Shared03.fact283 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact309 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h698 : Nonempty Bool := condition307
  have _h699 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic81 _ _ _ Shared01.fact48 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact310 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
private theorem fact311 : LocallyConnectedSpace (sp9) :=
  propLogic9 _ _ _ Shared02.fact536 fact310 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact312 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic134 _ _ _ Shared03.fact262 fact204 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact313 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h708 : Nonempty Bool := condition307
  have _h709 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic83 _ _ _ fact205 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact315 : ¬(TotallyDisconnectedSpace (sp9)) :=
  have _h712 : Nonempty Bool := condition307
  have _h713 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic83 _ _ _ fact207 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact316 : ¬(TotallySeparatedSpace (sp9)) :=
  have _h716 : Nonempty Bool := condition307
  have _h717 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic83 _ _ _ fact209 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h720 : Nonempty Bool := condition307
  have _h721 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic83 _ _ _ fact213 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact318 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic291 _ _ _ _ _ fact217 fact233 fact318 fact288 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h728 : Nonempty Bool := condition307
  have _h729 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic83 _ _ _ fact319 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact321 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
private theorem fact322 : ¬(DiscreteTopology (sp9)) :=
  have _h734 : Nonempty Bool := condition307
  propLogic52 _ _ fact321 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact323 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  have _h737 : Nonempty Bool := condition307
  have _h738 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic132 _ _ _ fact218 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact324 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  have _h741 : Nonempty Bool := condition307
  have _h742 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic132 _ _ _ fact198 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact325 : ¬(ContractibleSpace (sp9)) :=
  propLogic81 _ _ _ Shared01.fact49 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact326 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic135 _ _ _ Shared01.fact57 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact327 : CompactSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact240 fact217 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact328 : LocallyCompactSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact280 fact226 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact329 : SigmaCompactSpace (sp9) :=
  propLogic9 _ _ _ Shared01.fact80 fact228 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact330 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact73 fact283 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic83 _ _ _ fact235 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h759 : Nonempty Bool := condition307
  have _h760 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic265 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 fact232 fact289 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact334 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h765 : Nonempty Bool := condition307
  have _h766 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic266 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 Shared03.fact252 fact232 fact242 fact289 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact336 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h771 : Nonempty Bool := condition307
  have _h772 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic135 _ _ _ Shared01.fact77 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact337 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h775 : Nonempty Bool := condition307
  have _h776 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic267 _ _ _ _ _ fact217 fact295 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact338 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  have _h779 : Nonempty Bool := condition307
  have _h780 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic132 _ _ _ fact250 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact339 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  have _h783 : Nonempty Bool := condition307
  have _h784 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic132 _ _ _ fact253 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact340 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic278 _ _ _ _ _ _ _ _ Shared03.fact243 fact255 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact341 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic9 _ _ _ Shared02.fact522 fact257 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact342 : NormalSpace (sp9) :=
  have _h792 : Nonempty Bool := condition307
  propLogic210 _ _ _ Shared03.fact243 fact259 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact343 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic31 _ _ _ fact342 fact340 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp9)))
private theorem fact344 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact244 fact262 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact345 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact252 fact243 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact346 : ¬(PreconnectedSpace (sp10)) :=
  have _h800 : Nonempty Bool := condition307
  have _h801 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact347 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h804 : Nonempty Bool := condition307
  have _h805 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact348 : LocallyConnectedSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact536 fact310 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact350 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic83 _ _ _ fact198 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact351 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact350 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact352 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic83 _ _ _ fact205 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact353 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic83 _ _ _ fact207 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact354 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic83 _ _ _ fact209 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic83 _ _ _ fact213 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic83 _ _ _ fact319 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact357 : ¬(DiscreteTopology (sp10)) :=
  propLogic83 _ _ _ fact321 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic83 _ _ _ fact218 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact359 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact360 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact346 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact361 : CompactSpace (sp10) :=
  propLogic79 _ _ _ Shared03.fact240 fact217 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact362 : LocallyCompactSpace (sp10) :=
  propLogic79 _ _ _ Shared03.fact280 fact226 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact363 : SigmaCompactSpace (sp10) :=
  propLogic79 _ _ _ Shared01.fact80 fact228 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact364 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic81 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact365 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic189 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact366 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h844 : Nonempty Bool := condition307
  have _h845 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 fact232 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact367 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h850 : Nonempty Bool := condition307
  have _h851 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic270 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact252 fact243 Shared03.fact249 fact232 fact245 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact369 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact370 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic135 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact371 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared03.fact240 fact217 fact295 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact372 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic83 _ _ _ fact250 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact373 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic83 _ _ _ fact253 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact374 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact551 fact255 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact375 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact522 fact257 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact376 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact552 fact260 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact377 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic79 _ _ _ Shared03.fact244 fact262 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact378 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic79 _ _ _ Shared03.fact252 fact243 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact379 : TopologyByExample.PathPreconnectedSpace (sp5) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact380 : PreconnectedSpace (sp5) :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact381 : TopologyByExample.CWComplexSpace (sp5) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact382 : LocallyConnectedSpace (sp5) :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (sp5)))
private theorem fact383 : TopologicalSpace.MetrizableSpace (sp5) := TopologyByExample.Sphere.metrizableSpace
private theorem fact384 : T2Space (sp5) :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp5)))
private theorem fact385 : ¬(TopologyByExample.AsphericalSpace (sp5)) := TopologyByExample.CWManifolds.sphere_not_aspherical
private theorem fact386 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic5 _ _ fact385 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (sp5)))
private theorem fact387 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic87 _ _ _ fact384 fact386 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact388 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact389 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact390 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp5)))
private theorem fact391 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nonempty (sp5) := by
  have h891 : Nonempty (sp5) := TopologyByExample.Sphere.nonempty
  exact h891
private theorem fact393 : ¬(IndiscreteTopology (sp5)) :=
  have _h892 : Nonempty (sp5) := condition392
  propLogic5 _ _ fact391 (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (sp5)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic37 _ _ _ fact380 fact393 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact395 : TopologyByExample.LocallyArcConnectedSpace (sp5) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact396 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact397 : ¬(DiscreteTopology (sp5)) :=
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp5)))
private theorem fact398 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic78 _ _ _ fact395 fact397 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (sp5)))
private theorem fact399 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact400 : CompactSpace (sp5) := TopologyByExample.Sphere.compactSpace
private theorem fact401 : SigmaCompactSpace (sp5) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp5)))
private theorem fact402 : RegularSpace (sp5) :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (sp5)))
private theorem fact403 : T1Space (sp5) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp5)))
private theorem fact404 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem fact405 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic126 _ _ _ _ _ fact401 fact402 fact403 fact404 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact406 : ¬(ContractibleSpace (sp5)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem fact407 : ¬(TopologyByExample.FixedPointProperty (sp5)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem fact408 : LocallyCompactSpace (sp5) :=
  propLogic31 _ _ _ fact381 fact400 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (sp5)))
private theorem fact409 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact410 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  have _h914 : Nonempty (sp5) := condition392
  propLogic25 _ _ fact409 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (sp5)))
private theorem fact411 : TopologyByExample.BihomogeneousSpace (sp5) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact412 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact413 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic22 _ _ _ fact412 fact397 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (sp5)))
private theorem fact414 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact415 : ¬(TopologyByExample.RigidSpace (sp5)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact416 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (sp5)))
private theorem fact417 : TopologyByExample.FiniteDimensionalSpace (sp5) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact418 : TopologyByExample.EuclideanEmbeddable (sp5) := TopologyByExample.EuclideanEmbeddable.euclidean_subspace
private theorem fact419 : SecondCountableTopology (sp5) :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (sp5)))
private theorem fact420 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic80 _ _ _ _ fact417 fact419 fact402 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (sp5)))
private theorem fact421 : NormalSpace (sp5) :=
  propLogic8 _ _ _ fact400 fact384 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (sp5)))
private theorem fact422 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic31 _ _ _ fact421 fact417 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact423 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic9 _ _ _ fact383 fact409 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (sp5)))
private theorem fact424 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic31 _ _ _ fact381 fact400 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp5)))
private theorem fact425 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic117 _ _ _ fact233 fact218 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidSquare)))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact427 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact428 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic87 _ _ _ fact427 fact204 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact429 : ¬(PreconnectedSpace (sp11)) :=
  have _h943 : Nonempty Unit := condition154
  have _h944 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact430 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h947 : Nonempty Unit := condition154
  have _h948 : Nonempty TopologyByExample.RigidSquare := condition193
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact431 : LocallyConnectedSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact278 fact310 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact432 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact429 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact433 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  propLogic69 _ _ _ fact198 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact434 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic5 _ _ fact433 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp11)))
private theorem fact435 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ fact205 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact436 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ fact207 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact437 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic69 _ _ _ fact209 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact438 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic69 _ _ _ fact213 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact439 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic69 _ _ _ fact319 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact440 : ¬(DiscreteTopology (sp11)) :=
  propLogic69 _ _ _ fact321 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact441 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic69 _ _ _ fact218 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact442 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact430 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact443 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact444 : CompactSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact265 fact217 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact445 : LocallyCompactSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact277 fact226 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact446 : SigmaCompactSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact287 fact228 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact447 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic59 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact448 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic68 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact449 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h987 : Nonempty Unit := condition154
  have _h988 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic268 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 fact232 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact450 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact449 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact451 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  have _h993 : Nonempty Unit := condition154
  have _h994 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic269 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact286 fact243 Shared00.fact289 fact232 fact245 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact452 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact450 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact453 : TopologyByExample.RigidSpace (sp11) :=
  have _h999 : Nonempty Unit := condition154
  have _h1000 : Nontrivial TopologyByExample.RigidSquare := condition237
  propLogic282 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact289 fact232 Shared00.fact282 fact211 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact454 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) :=
  propLogic227 _ _ _ _ _ Shared00.fact265 fact217 fact295 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact455 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic69 _ _ _ fact250 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact456 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) :=
  propLogic69 _ _ _ fact253 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact457 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact273 fact255 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact458 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact270 fact257 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact459 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact290 fact260 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact460 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact268 fact262 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact461 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic103 _ _ _ Shared00.fact286 fact243 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition462 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h1019 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1019
private theorem fact463 : ¬(PreconnectedSpace (sp0)) :=
  have _h1020 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition462
  have _h1021 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact464 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1024 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition462
  have _h1025 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact465 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact310 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact466 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact463 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact467 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact466 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact468 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic103 _ _ _ Shared03.fact318 Shared02.fact272 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact469 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact470 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact355 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact472 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact343 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact473 : ¬(DiscreteTopology (sp0)) :=
  propLogic59 _ _ _ Shared03.fact311 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact474 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact337 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact475 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic103 _ _ _ Shared03.fact335 Shared01.fact427 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact476 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact464 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact477 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact463 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact478 : ¬(CompactSpace (sp0)) :=
  propLogic69 _ _ _ fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact479 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic69 _ _ _ fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact480 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic69 _ _ _ fact56 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact481 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact329 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact482 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic104 _ _ _ Shared01.fact428 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h1064 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h1064
private theorem fact484 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1065 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition483
  have _h1066 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact317 Shared02.fact259 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact485 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact484 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact486 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1071 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition483
  have _h1072 : Nonempty TopologyByExample.RSWSpace := condition39
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact346 Shared02.fact238 Shared03.fact317 Shared02.fact259 Shared01.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact487 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact485 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact488 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact489 : SecondCountableTopology (sp0) :=
  propLogic103 _ _ _ Shared03.fact332 Shared02.fact239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact490 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic59 _ _ _ Shared03.fact313 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1083 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1078 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact489 fact490 h1083
  exact h1078
private theorem fact492 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact252 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact493 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact251 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact494 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact243 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact495 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared02.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact496 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic103 _ _ _ Shared03.fact306 Shared02.fact234 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact497 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic103 _ _ _ Shared03.fact346 Shared02.fact238 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition498 : Nonempty (OnePoint ℕ) := by
  have h1099 : Nonempty (OnePoint ℕ) := inferInstance
  exact h1099
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition499 : Nonempty (ℕ × OnePoint ℕ) := by
  have h1098 : Nonempty ℕ := condition191
  let : Nonempty ℕ := h1098
  have h1100 : Nonempty (OnePoint ℕ) := condition498
  let : Nonempty (OnePoint ℕ) := h1100
  have h1097 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h1097
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition500 : Nonempty TopologyByExample.FiniteRSW.SumSpace := by
  have h1102 : Nonempty TopologyByExample.FiniteRSW.SumSpace := inferInstance
  exact h1102
private theorem fact501 : ¬(PreconnectedSpace (sp2)) :=
  have _h1101 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1103 : Nonempty TopologyByExample.FiniteRSW.SumSpace := condition500
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact502 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h1106 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1107 : Nonempty TopologyByExample.FiniteRSW.SumSpace := condition500
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact503 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact504 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact505 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact504 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact506 : TotallySeparatedSpace TopologyByExample.FiniteRSW.SumSpace := TopologyByExample.FiniteRSW.sum_totallySeparated
private theorem fact507 : TotallyDisconnectedSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact508 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic4 _ _ fact507 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact509 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact169 fact508 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact510 : TotallyDisconnectedSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact164 fact507 («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact511 : ZeroDimensionalSpace (OnePoint ℕ) :=
  propLogic54 _ _ _ Shared03.fact391 Shared02.fact145 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact512 : T0Space (OnePoint ℕ) :=
  propLogic42 _ _ Shared03.fact411 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact513 : TotallySeparatedSpace (OnePoint ℕ) :=
  propLogic14 _ _ _ fact511 fact512 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint ℕ)))
private theorem fact514 : TotallySeparatedSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ Shared03.fact412 fact513 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact515 : TotallySeparatedSpace (sp2) :=
  propLogic103 _ _ _ fact514 fact506 («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact516 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem fact517 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact518 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem fact519 : SecondCountableTopology TopologyByExample.FiniteRSW.SumSpace :=
  propLogic8 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact520 : T2Space TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact521 : T1Space TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact522 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) := TopologyByExample.FiniteRSW.not_finiteDimensional
private theorem fact523 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact524 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic5 _ _ fact523 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact525 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic88 _ _ _ _ fact519 fact521 fact524 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact525 («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact527 : RegularSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact528 : TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact529 : ¬(SigmaCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic108 _ _ _ _ _ fact527 fact521 fact528 fact523 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact530 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic0 _ _ _ fact519 fact529 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact531 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic69 _ _ _ fact530 («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact532 : ¬(DiscreteTopology (sp2)) :=
  propLogic59 _ _ _ Shared02.fact116 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact533 : TopologyByExample.PunctiformSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact534 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact152 fact533 («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact535 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic103 _ _ _ Shared02.fact131 fact528 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact536 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact537 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact501 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact538 : ¬(CompactSpace (sp2)) :=
  propLogic59 _ _ _ Shared02.fact97 («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact539 : LindelofSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact519 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact540 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic37 _ _ _ fact539 fact529 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact541 : ¬(LocallyCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic6 _ _ fact540 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact542 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact541 («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact543 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact529 («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact544 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic59 _ _ _ Shared02.fact149 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact545 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic68 _ _ _ Shared02.fact137 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact546 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic49 _ _ _ _ _ _ _ _ _ _ Shared03.fact396 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact547 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic41 _ _ _ _ Shared01.fact471 Shared01.fact472 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
private theorem fact548 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic14 _ _ _ fact546 fact547 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact549 : LocallyCompactSpace (ℕ × OnePoint ℕ) :=
  propLogic31 _ _ _ Shared03.fact401 fact548 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact550 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h1196 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1197 : Nonempty TopologyByExample.FiniteRSW.SumSpace := condition500
  propLogic224 _ _ _ _ _ fact549 fact541 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact551 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact550 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact552 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic205 _ _ _ _ _ _ _ Shared02.fact159 fact519 Shared02.fact156 Shared02.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact553 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact551 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact554 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact555 : SecondCountableTopology (sp2) :=
  propLogic103 _ _ _ Shared02.fact159 fact519 («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact556 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic69 _ _ _ fact524 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h1212 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h1207 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact555 fact556 h1212
  exact h1207
private theorem fact558 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic69 _ _ _ fact523 («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact559 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact522 («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact560 : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem fact561 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact114 fact560 («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact562 : PerfectlyNormalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact563 : CompletelyNormalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2 _ _ fact562 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact564 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic19 _ _ _ _ fact519 fact563 fact560 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact565 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact170 fact564 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact566 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact106 fact516 («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact567 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic103 _ _ _ Shared02.fact162 fact518 («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition568 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := by
  have h1233 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
  exact h1233
private theorem fact569 : ¬(PreconnectedSpace (sp3)) :=
  have _h1232 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1234 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := condition568
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact570 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h1237 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1238 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := condition568
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact571 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact572 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact569 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact573 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact572 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact574 : TotallySeparatedSpace (TopologyByExample.FiniteRSW.Cut 2) := TopologyByExample.FiniteRSW.cut_two_totallySeparated
private theorem fact575 : TotallyDisconnectedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact576 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact577 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact169 fact576 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact578 : TotallyDisconnectedSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact164 fact575 («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact579 : TotallySeparatedSpace (sp3) :=
  propLogic103 _ _ _ fact514 fact574 («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact580 : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
private theorem fact581 : TopologicalSpace.MetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact582 : TopologicalSpace.SeparableSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
private theorem fact583 : SecondCountableTopology (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic8 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact584 : T2Space (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact585 : T1Space (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact584 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact586 : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FiniteRSW.Cut 2)) := TopologyByExample.FiniteRSW.not_dimAtMostOne
private theorem fact587 : ¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic5 _ _ fact586 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact588 : ¬(ZeroDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic88 _ _ _ _ fact583 fact585 fact587 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic69 _ _ _ fact588 («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact590 : RegularSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact591 : TopologyByExample.HasCountableDispersionSet (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact575 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact592 : ¬(SigmaCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic108 _ _ _ _ _ fact590 fact585 fact591 fact586 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact593 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic0 _ _ _ fact583 fact592 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact594 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic69 _ _ _ fact593 («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact595 : ¬(DiscreteTopology (sp3)) :=
  propLogic59 _ _ _ Shared02.fact116 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact596 : TopologyByExample.PunctiformSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact575 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact597 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact152 fact596 («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact598 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic103 _ _ _ Shared02.fact131 fact591 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact599 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact570 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact600 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact569 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact601 : ¬(CompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact97 («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact602 : LindelofSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact603 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic37 _ _ _ fact602 fact592 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact604 : ¬(LocallyCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic6 _ _ fact603 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact605 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic69 _ _ _ fact604 («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact606 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic69 _ _ _ fact592 («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact607 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared02.fact149 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact608 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic68 _ _ _ Shared02.fact137 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact609 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1309 : Nonempty (ℕ × OnePoint ℕ) := condition499
  have _h1310 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := condition568
  propLogic224 _ _ _ _ _ fact549 fact604 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact610 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact609 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact611 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic205 _ _ _ _ _ _ _ Shared02.fact159 fact583 Shared02.fact156 Shared02.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact612 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact613 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic64 _ _ _ Shared02.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact614 : SecondCountableTopology (sp3) :=
  propLogic103 _ _ _ Shared02.fact159 fact583 («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact615 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic69 _ _ _ fact587 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h1325 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h1320 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact614 fact615 h1325
  exact h1320
private theorem fact617 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic69 _ _ _ fact586 («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact618 : TopologyByExample.FiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) := TopologyByExample.FiniteRSW.cut_two_finiteDimensional
private theorem fact619 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact121 fact618 («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact620 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic80 _ _ _ _ fact618 fact583 fact590 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact621 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact114 fact620 («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact622 : ParacompactSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact623 : NormalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic9 _ _ _ fact622 fact584 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact624 : TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic31 _ _ _ fact623 fact618 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact625 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact170 fact624 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact626 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact106 fact580 («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact627 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic103 _ _ _ Shared02.fact162 fact582 («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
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
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact119, fact120, fact84, fact121, fact122, Shared02.fact272, Shared02.fact259, Shared02.fact248, fact55, fact124, fact83, Shared02.fact260, Shared01.fact427, fact125, fact126, fact57, fact60, fact56, Shared01.fact429, Shared01.fact428, fact127, fact128, fact82, fact129, Shared01.fact431, fact131, fact130, Shared02.fact252, Shared02.fact251, Shared02.fact243, Shared02.fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact119) (dec_false fact120) (dec_false fact84) (dec_false fact121) (dec_false fact122) (dec_true Shared02.fact272) (dec_true Shared02.fact259) (dec_true Shared02.fact248) (dec_false fact55) (dec_false fact124) (dec_false fact83) (dec_true Shared02.fact260) (dec_true Shared01.fact427) (dec_false fact125) (dec_false fact126) (dec_false fact57) (dec_false fact60) (dec_false fact56) (dec_false Shared01.fact429) (dec_true Shared01.fact428) (dec_false fact127) (dec_false fact128) (dec_false fact82) (dec_false fact129) (dec_false Shared01.fact431) (dec_false fact131) (dec_false fact130) (dec_false Shared02.fact252) (dec_false Shared02.fact251) (dec_false Shared02.fact243) (dec_false Shared02.fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared02.fact234, Shared02.fact238⟩, realises28⟩
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared02.fact453, Shared02.fact452, Shared02.fact466, fact132, fact133, Shared02.fact471, fact134, fact135, fact138, fact139, fact142, fact143, Shared02.fact464, Shared02.fact451, Shared02.fact463, Shared02.fact446, Shared02.fact465, Shared02.fact445, Shared02.fact467, fact145, fact146, fact147, fact149, fact151, fact136, fact153, fact152, Shared02.fact462, Shared02.fact461, Shared02.fact457, Shared02.fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared02.fact453) (dec_true Shared02.fact452) (dec_true Shared02.fact466) (dec_false fact132) (dec_false fact133) (dec_false Shared02.fact471) (dec_false fact134) (dec_false fact135) (dec_false fact138) (dec_false fact139) (dec_false fact142) (dec_false fact143) (dec_false Shared02.fact464) (dec_true Shared02.fact451) (dec_false Shared02.fact463) (dec_false Shared02.fact446) (dec_false Shared02.fact465) (dec_false Shared02.fact445) (dec_false Shared02.fact467) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_true fact136) (dec_false fact153) (dec_false fact152) (dec_false Shared02.fact462) (dec_false Shared02.fact461) (dec_false Shared02.fact457) (dec_false Shared02.fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared02.fact447, Shared02.fact454⟩, realises49⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨fact155, fact156, fact157, fact158, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact159, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact176, fact177, fact178, fact179, fact180, fact183, fact182, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact159) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact183) (dec_false fact182) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact188, fact189⟩, realises51⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact194, fact195, fact196, fact197, fact200, fact206, fact208, fact210, fact214, fact215, fact216, fact219, fact199, fact220, fact221, fact222, fact227, fact229, fact230, fact236, fact238, fact239, fact246, fact247, fact248, fact252, fact251, fact254, fact256, fact258, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact200) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact219) (dec_false fact199) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact227) (dec_true fact229) (dec_false fact230) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact252) (dec_false fact251) (dec_false fact254) (dec_true fact256) (dec_true fact258) (dec_true fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact263, fact264⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact284, fact285, fact290, fact291, fact292, fact293, fact294, fact296, fact297, fact298, fact299, fact300, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_false fact284) (dec_false fact285) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact305, fact306⟩, realises77⟩
-- 0010000000000001110000000000111: product(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.RigidSquare))) := ⟨fact308, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  Core.mk_realises 1879277572 (dec_false fact308) (dec_false fact309) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_true fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277572 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨fact344, fact345⟩, realises78⟩
-- 0010000000000001110100000000111: sum(finite-discrete, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Bool) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact346, fact347, fact348, fact349, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact350, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  Core.mk_realises 1879801860 (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact350) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801860 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact377, fact378⟩, realises85⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨fact380, fact379, fact382, fact387, fact388, fact386, fact389, fact390, fact394, fact398, fact397, fact399, fact405, fact406, fact407, fact400, fact408, fact401, fact410, fact413, fact412, fact411, fact414, fact391, fact415, fact396, fact416, fact404, fact417, fact420, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true fact380) (dec_true fact379) (dec_true fact382) (dec_false fact387) (dec_false fact388) (dec_false fact386) (dec_false fact389) (dec_false fact390) (dec_false fact394) (dec_false fact398) (dec_false fact397) (dec_false fact399) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact400) (dec_true fact408) (dec_true fact401) (dec_false fact410) (dec_false fact413) (dec_true fact412) (dec_true fact411) (dec_true fact414) (dec_false fact391) (dec_false fact415) (dec_false fact396) (dec_false fact416) (dec_false fact404) (dec_true fact417) (dec_true fact420) (dec_true fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact423, fact424⟩, realises94⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨fact232, fact202, fact310, fact425, fact203, fact205, fact207, fact209, fact213, fact319, fact321, fact218, fact198, fact201, fact231, fact217, fact226, fact228, fact283, fact235, fact289, fact426, fact245, fact428, fact211, fact295, fact250, fact253, fact255, fact257, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true fact232) (dec_true fact202) (dec_true fact310) (dec_false fact425) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact213) (dec_false fact319) (dec_false fact321) (dec_false fact218) (dec_false fact198) (dec_true fact201) (dec_true fact231) (dec_true fact217) (dec_true fact226) (dec_true fact228) (dec_false fact283) (dec_false fact235) (dec_false fact289) (dec_false fact426) (dec_false fact245) (dec_false fact428) (dec_true fact211) (dec_false fact295) (dec_false fact250) (dec_false fact253) (dec_true fact255) (dec_true fact257) (dec_true fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨fact262, fact243⟩, realises100⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact429, fact430, fact431, fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact433, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact433) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_true fact458) (dec_true fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact460, fact461⟩, realises101⟩
-- 0000010000001000000100000000000: sum(arcless-hereditarily-decomposable-continuum, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact484, fact485, fact486, fact487, fact488, fact491, fact490, fact492, fact493, fact494, fact495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact491) (dec_false fact490) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact496, fact497⟩, realises203⟩
-- 0000011100011000000100000000011: sum(discrete-naturals-times-opc-discrete-naturals, rsw-section-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) := ⟨fact501, fact502, fact503, fact504, fact505, fact509, fact510, fact515, fact526, fact531, fact532, fact534, fact535, fact536, fact537, fact538, fact542, fact543, fact544, fact545, fact550, fact551, fact552, fact553, fact554, fact557, fact556, fact558, fact559, fact561, fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)) = (fun i ↦ (1611143392 : Nat).testBit i.val) :=
  Core.mk_realises 1611143392 (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact509) (dec_true fact510) (dec_true fact515) (dec_false fact526) (dec_false fact531) (dec_false fact532) (dec_true fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact557) (dec_false fact556) (dec_false fact558) (dec_false fact559) (dec_true fact561) (dec_true fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611143392 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)), inferInstance, ⟨fact566, fact567⟩, realises259⟩
-- 0000011100011000000100000000111: sum(discrete-naturals-times-opc-discrete-naturals, rsw-two-coordinate-section)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) := ⟨fact569, fact570, fact571, fact572, fact573, fact577, fact578, fact579, fact589, fact594, fact595, fact597, fact598, fact599, fact600, fact601, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact616, fact615, fact617, fact619, fact621, fact625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)) = (fun i ↦ (1879578848 : Nat).testBit i.val) :=
  Core.mk_realises 1879578848 (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact577) (dec_true fact578) (dec_true fact579) (dec_false fact589) (dec_false fact594) (dec_false fact595) (dec_true fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact616) (dec_false fact615) (dec_false fact617) (dec_true fact619) (dec_true fact621) (dec_true fact625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879578848 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)), inferInstance, ⟨fact626, fact627⟩, realises260⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
