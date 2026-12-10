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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp1 := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3 := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp4 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : PreconnectedSpace (sp3) :=
  propLogic9 _ _ _ Shared00.fact68 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic9 _ _ _ Shared00.fact67 Shared02.fact389 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : LocallyConnectedSpace (sp3) :=
  propLogic9 _ _ _ Shared00.fact91 Shared02.fact410 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic115 _ _ _ Shared00.fact84 Shared02.fact397 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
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
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h13 : Nonempty Circle := condition5
  have _h15 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic92 _ _ _ Shared00.fact101 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h18 : Nonempty Circle := condition5
  have _h19 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic92 _ _ _ Shared00.fact100 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h22 : Nonempty Circle := condition5
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic92 _ _ _ Shared00.fact102 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h26 : Nonempty Circle := condition5
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic92 _ _ _ Shared00.fact104 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h30 : Nonempty Circle := condition5
  have _h31 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic92 _ _ _ Shared00.fact96 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(DiscreteTopology (sp3)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic40 _ _ Shared02.fact445 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h37 : Nonempty Circle := condition5
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic116 _ _ _ Shared00.fact94 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : CountablyCompactSpace Circle :=
  propLogic4 _ _ Shared02.fact421 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact15 : BaireSpace Circle :=
  propLogic9 _ _ _ fact14 Shared02.fact432 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h45 : Nonempty Circle := condition5
  have _h46 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ fact15 Shared02.fact456 Shared02.fact446 Shared02.fact416 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(ContractibleSpace (sp3)) :=
  propLogic92 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic116 _ _ _ Shared00.fact85 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(CompactSpace (sp3)) :=
  have _h53 : Nonempty Circle := condition5
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic94 _ _ _ Shared02.fact383 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyCompactSpace (sp3)) :=
  have _h57 : Nonempty Circle := condition5
  have _h58 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared02.fact409 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(SigmaCompactSpace (sp3)) :=
  have _h61 : Nonempty Circle := condition5
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic94 _ _ _ Shared02.fact382 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic93 _ _ _ Shared00.fact93 Shared02.fact411 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic92 _ _ _ Shared02.fact446 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h70 : Nonempty Circle := condition5
  have _h71 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic94 _ _ _ Shared02.fact418 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic119 _ _ _ fact24 fact22 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact27 : SecondCountableTopology (sp3) :=
  propLogic9 _ _ _ Shared02.fact431 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic9 _ _ _ Shared02.fact423 Shared02.fact384 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : BaireSpace (sp3) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic120 _ _ _ _ _ fact0 fact27 fact29 fact25 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h87 : Nonempty Circle := condition5
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic116 _ _ _ Shared00.fact95 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h91 : Nonempty Circle := condition5
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic121 _ _ _ _ _ Shared02.fact421 Shared02.fact444 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h95 : Nonempty Circle := condition5
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic115 _ _ _ Shared00.fact101 Shared02.fact412 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h99 : Nonempty Circle := condition5
  have _h100 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared02.fact404 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h103 : Nonempty Circle := condition5
  have _h104 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared02.fact403 («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h107 : Nonempty Circle := condition5
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared02.fact401 («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h111 : Nonempty Circle := condition5
  have _h112 : Nonempty TopologyByExample.RigidRealPower := condition6
  propLogic118 _ _ _ Shared02.fact400 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic9 _ _ _ Shared02.fact430 Shared02.fact392 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic193 _ _ _ _ Shared02.fact384 Shared02.fact392 Shared02.fact406 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ Shared02.fact406 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact42 : T2Space TopologyByExample.RigidRealPower :=
  propLogic4 _ _ Shared02.fact385 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
private theorem fact43 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic29 _ _ _ _ Shared02.fact390 fact43 Shared02.fact397 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic71 _ _ _ Shared02.fact394 Shared02.fact397 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic227 _ _ _ Shared02.fact394 Shared02.fact397 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic71 _ _ _ fact47 Shared02.fact397 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h135 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h134 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared02.fact399 Shared02.fact407 h135
  exact h134
private theorem fact50 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact51 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact52 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact54 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact55 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact56 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact57 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact59 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact60 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic23 _ _ _ fact57 fact59 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact61 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic70 _ _ _ fact56 fact60 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact62 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty TopologyByExample.RigidHilbertCube := by
  have h152 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  exact h152
private theorem fact64 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h153 : Nonempty TopologyByExample.RigidHilbertCube := condition63
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact65 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic49 _ _ _ fact53 fact64 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact67 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact68 : T0Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact69 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic49 _ _ _ fact68 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact70 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact71 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic82 _ _ _ _ _ fact57 fact56 fact70 fact71 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact73 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact74 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact75 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact76 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact77 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact78 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : BaireSpace TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact78 fact74 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact80 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  propLogic56 _ _ _ _ _ fact56 fact79 fact77 fact52 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact81 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact82 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic29 _ _ _ _ fact51 fact81 fact64 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact83 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact84 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic12 _ _ _ fact84 fact71 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact86 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact88 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic21 _ _ _ fact78 fact87 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidHilbertCube) :=
  propLogic71 _ _ _ fact67 fact64 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact90 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic70 _ _ _ fact88 fact89 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact91 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic71 _ _ _ fact91 fact64 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h211 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h208 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact88 fact93 h211
  exact h208
private theorem fact95 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact96 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact97 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic73 _ _ _ _ fact88 fact96 fact97 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact99 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic74 _ _ _ _ fact88 fact74 fact98 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact100 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact101 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact55 fact75 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty Unit := by
  have h227 : Nonempty Unit := inferInstance
  exact h227
private theorem fact104 : ¬(PreconnectedSpace (sp4)) :=
  have _h228 : Nonempty Unit := condition103
  have _h229 : Nonempty TopologyByExample.RigidHilbertCube := condition63
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact105 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h232 : Nonempty Unit := condition103
  have _h233 : Nonempty TopologyByExample.RigidHilbertCube := condition63
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact106 : LocallyConnectedSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact194 fact54 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact107 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact108 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic48 _ _ _ fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact109 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact110 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic48 _ _ _ fact65 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact111 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic48 _ _ _ fact59 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact112 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic48 _ _ _ fact66 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic48 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact114 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic48 _ _ _ fact72 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact115 : ¬(DiscreteTopology (sp4)) :=
  propLogic48 _ _ _ fact73 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact116 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic48 _ _ _ fact60 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact117 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact118 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact119 : CompactSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact178 fact57 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact120 : LocallyCompactSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact193 fact76 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact121 : SigmaCompactSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact200 fact77 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact122 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic44 _ _ _ Shared01.fact195 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact123 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic168 _ _ _ Shared01.fact192 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nontrivial TopologyByExample.RigidHilbertCube := by
  have h273 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  exact h273
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h272 : Nonempty Unit := condition103
  have _h274 : Nontrivial TopologyByExample.RigidHilbertCube := condition124
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact203 fact51 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact127 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h279 : Nonempty Unit := condition103
  have _h280 : Nontrivial TopologyByExample.RigidHilbertCube := condition124
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact199 fact102 Shared01.fact203 fact51 fact90 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact129 : TopologyByExample.RigidSpace (sp4) :=
  have _h285 : Nonempty Unit := condition103
  have _h286 : Nontrivial TopologyByExample.RigidHilbertCube := condition124
  propLogic224 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact203 fact51 Shared01.fact196 fact67 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact130 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ Shared01.fact178 fact57 fact94 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact131 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic48 _ _ _ fact93 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact132 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic48 _ _ _ fact100 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact133 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic48 _ _ _ fact99 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact134 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic48 _ _ _ fact98 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact135 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic48 _ _ _ fact97 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact136 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact181 fact101 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact137 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic57 _ _ _ Shared01.fact199 fact102 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty ℕ := by
  have h307 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h307
  have h306 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h307
    exact (inferInstance))
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h308 : Nonempty ℕ := condition138
  let : Nonempty ℕ := h308
  have h305 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h310 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h310
private theorem fact141 : ¬(PreconnectedSpace (sp0)) :=
  have _h309 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition139
  have _h311 : Nonempty TopologyByExample.RealProjectivePlane := condition140
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact142 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h314 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition139
  have _h315 : Nonempty TopologyByExample.RealProjectivePlane := condition140
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact143 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact489 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact144 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact145 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic94 _ _ _ Shared00.fact315 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact146 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact147 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact328 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact148 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact324 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact329 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact150 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact331 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact327 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact152 : ¬(DiscreteTopology (sp0)) :=
  propLogic94 _ _ _ Shared00.fact314 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact153 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact325 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact154 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact155 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact156 : ¬(CompactSpace (sp0)) :=
  propLogic92 _ _ _ Shared02.fact462 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact157 : LocallyCompactSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact484 Shared00.fact319 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact158 : SigmaCompactSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact498 Shared00.fact322 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact159 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact323 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact160 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic159 _ _ _ Shared02.fact482 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h355 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h355
private theorem fact162 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h354 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition139
  have _h356 : Nontrivial TopologyByExample.RealProjectivePlane := condition161
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact499 Shared00.fact306 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact164 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic184 _ _ _ _ _ _ _ Shared02.fact494 Shared00.fact310 Shared02.fact493 Shared02.fact477 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact165 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic118 _ _ _ Shared00.fact326 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact167 : SecondCountableTopology (sp0) :=
  propLogic91 _ _ _ Shared02.fact494 Shared00.fact310 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic94 _ _ _ Shared00.fact316 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h371 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h366 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact167 fact168 h371
  exact h366
private theorem fact170 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic94 _ _ _ Shared00.fact312 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact479 Shared00.fact307 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact473 Shared00.fact311 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact504 Shared00.fact330 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact471 Shared00.fact302 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact175 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic91 _ _ _ Shared02.fact496 Shared00.fact309 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared00.fact321 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact177 : T1Space (sp1) :=
  propLogic91 _ _ _ Shared03.fact110 fact176 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact178 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic159 _ _ _ Shared03.fact107 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact179 : ¬(DiscreteTopology (sp1)) :=
  propLogic92 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact180 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact181 : ¬(PreconnectedSpace (sp1)) :=
  propLogic206 _ _ _ _ fact177 fact178 fact180 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp1)))
private theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact183 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic92 _ _ _ Shared03.fact112 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact328 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact185 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic0 _ _ _ fact177 fact184 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact186 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic94 _ _ _ Shared00.fact315 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact188 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact324 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact189 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact329 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact331 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact191 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact327 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact325 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact193 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact194 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact195 : CompactSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact78 Shared00.fact296 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact196 : LocallyCompactSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact108 Shared00.fact319 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact197 : SigmaCompactSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact118 Shared00.fact322 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact198 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic92 _ _ _ Shared03.fact106 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact199 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic160 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact107 Shared00.fact314 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact200 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact201 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic184 _ _ _ _ _ _ _ Shared03.fact87 Shared00.fact310 Shared03.fact105 Shared03.fact99 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact202 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact203 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic116 _ _ _ Shared03.fact115 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact204 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact78 Shared00.fact296 Shared00.fact313 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic94 _ _ _ Shared00.fact316 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact206 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact312 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact207 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact101 Shared00.fact307 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact208 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact94 Shared00.fact311 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact209 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact124 Shared00.fact330 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact210 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact90 Shared00.fact302 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact211 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic91 _ _ _ Shared03.fact117 Shared00.fact309 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty (ℕ → Bool) := by
  have h457 : Nonempty (ℕ → Bool) := inferInstance
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty TopologyByExample.RigidDendrite := by
  have h459 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h459
private theorem fact214 : ¬(PreconnectedSpace (sp2)) :=
  have _h458 : Nonempty (ℕ → Bool) := condition212
  have _h460 : Nonempty TopologyByExample.RigidDendrite := condition213
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact215 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h463 : Nonempty (ℕ → Bool) := condition212
  have _h464 : Nonempty TopologyByExample.RigidDendrite := condition213
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact216 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact160 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact217 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact218 : T1Space (sp2) :=
  propLogic57 _ _ _ Shared03.fact137 Shared03.fact316 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact219 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact220 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact221 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact335 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact222 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact337 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact332 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact173 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact225 : ¬(DiscreteTopology (sp2)) :=
  propLogic44 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact226 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact333 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact227 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic57 _ _ _ Shared02.fact40 Shared03.fact324 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact228 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact229 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact230 : CompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact134 Shared03.fact303 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact231 : LocallyCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact156 Shared03.fact329 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact232 : SigmaCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact164 Shared03.fact322 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact166 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact234 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ Shared03.fact320 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact235 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic29 _ _ _ _ Shared03.fact309 Shared03.fact316 fact234 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic53 _ _ _ Shared03.fact140 fact235 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nontrivial TopologyByExample.RigidDendrite := by
  have h510 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h510
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h509 : Nonempty (ℕ → Bool) := condition212
  have _h511 : Nontrivial TopologyByExample.RigidDendrite := condition237
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact309 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact240 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h516 : Nonempty (ℕ → Bool) := condition212
  have _h517 : Nontrivial TopologyByExample.RigidDendrite := condition237
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact176 Shared03.fact315 Shared03.fact180 Shared03.fact309 Shared03.fact321 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact242 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact243 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ Shared03.fact134 Shared03.fact303 Shared03.fact313 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact244 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ Shared03.fact312 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact245 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic57 _ _ _ Shared02.fact36 Shared03.fact325 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact246 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared02.fact37 Shared03.fact326 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact247 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact144 Shared03.fact327 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact248 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared02.fact67 Shared03.fact338 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact249 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact128 Shared03.fact304 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact250 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact176 Shared03.fact315 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition251 : Nonempty Bool := by
  have h542 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h542
  have h541 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h542
    exact (inferInstance))
  exact h541
private theorem fact252 : ¬(PreconnectedSpace (sp5)) :=
  have _h540 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h543 : Nonempty Bool := condition251
  propLogic48 _ _ _ Shared03.fact45 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h546 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h547 : Nonempty Bool := condition251
  propLogic48 _ _ _ Shared03.fact46 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact254 : LocallyConnectedSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact330 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic139 _ _ _ fact234 Shared03.fact44 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact255 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact257 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h556 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h557 : Nonempty Bool := condition251
  propLogic44 _ _ _ Shared03.fact336 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact258 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h560 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h561 : Nonempty Bool := condition251
  propLogic44 _ _ _ Shared03.fact335 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h564 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h565 : Nonempty Bool := condition251
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h568 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h569 : Nonempty Bool := condition251
  propLogic44 _ _ _ Shared03.fact332 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h572 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h573 : Nonempty Bool := condition251
  propLogic44 _ _ _ Shared03.fact334 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact262 : ¬(DiscreteTopology (sp5)) :=
  have _h576 : Nonempty Bool := condition251
  propLogic40 _ _ Shared03.fact320 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h579 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h580 : Nonempty Bool := condition251
  propLogic55 _ _ _ Shared03.fact333 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact264 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  have _h583 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h584 : Nonempty Bool := condition251
  propLogic150 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact324 Shared03.fact48 Shared03.fact64 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact265 : ¬(ContractibleSpace (sp5)) :=
  propLogic48 _ _ _ Shared03.fact47 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact266 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic41 _ _ _ Shared03.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact267 : CompactSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact303 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact268 : LocallyCompactSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact329 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact269 : SigmaCompactSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact322 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact270 : BaireSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact304 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidDendrite)))
private theorem fact271 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact272 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  propLogic56 _ _ _ _ _ Shared03.fact310 fact270 Shared03.fact322 fact271 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidDendrite)))
private theorem fact273 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ fact272 Shared03.fact63 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic44 _ _ _ fact235 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact275 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact318 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem fact276 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ fact275 Shared03.fact314 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact277 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h609 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h610 : Nonempty Bool := condition251
  propLogic182 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact309 fact276 Shared03.fact64 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact279 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h615 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h616 : Nonempty Bool := condition251
  propLogic178 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact309 Shared03.fact311 fact276 Shared03.fact64 Shared03.fact69 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact280 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h621 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h622 : Nonempty Bool := condition251
  propLogic41 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact282 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h625 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h626 : Nonempty Bool := condition251
  propLogic151 _ _ _ _ _ Shared03.fact303 Shared03.fact313 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h629 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h630 : Nonempty Bool := condition251
  propLogic55 _ _ _ Shared03.fact312 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact284 : RegularSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact323 Shared03.fact66 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact285 : T1Space (sp5) :=
  propLogic34 _ _ _ Shared03.fact316 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact286 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic38 _ _ _ _ _ fact269 fact284 fact285 fact264 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact287 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp5)))
private theorem fact288 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact327 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact289 : SecondCountableTopology (sp5) :=
  propLogic34 _ _ _ Shared03.fact311 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact290 : CompletelyNormalSpace (sp5) :=
  have _h646 : Nonempty Bool := condition251
  propLogic109 _ _ _ Shared03.fact40 Shared03.fact307 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact291 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic19 _ _ _ _ fact289 fact290 fact288 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact304 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact293 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic34 _ _ _ Shared03.fact315 Shared03.fact69 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact294 : ¬(PreconnectedSpace (sp7)) :=
  have _h654 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h655 : Nonempty ℕ := condition138
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact295 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h658 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h659 : Nonempty ℕ := condition138
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact296 : LocallyConnectedSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact330 Shared03.fact157 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact298 : T1Space (sp7) :=
  propLogic91 _ _ _ Shared03.fact316 Shared03.fact109 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact301 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact335 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact302 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact337 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact332 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact304 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact334 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact305 : ¬(DiscreteTopology (sp7)) :=
  propLogic92 _ _ _ Shared03.fact320 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact306 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact333 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact307 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic91 _ _ _ Shared03.fact324 Shared03.fact102 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact308 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact309 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact310 : ¬(CompactSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact98 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact311 : LocallyCompactSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact329 Shared03.fact158 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact312 : SigmaCompactSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact322 Shared03.fact178 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact314 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic102 _ _ _ Shared03.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact315 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h700 : Nontrivial TopologyByExample.RigidDendrite := condition237
  have _h701 : Nonempty ℕ := condition138
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact309 Shared03.fact183 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact316 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h706 : Nontrivial TopologyByExample.RigidDendrite := condition237
  have _h707 : Nonempty ℕ := condition138
  propLogic228 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact315 Shared03.fact116 Shared03.fact309 Shared03.fact183 Shared03.fact321 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact319 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic118 _ _ _ Shared02.fact103 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact320 : SecondCountableTopology (sp7) :=
  propLogic91 _ _ _ Shared03.fact311 Shared03.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact321 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic92 _ _ _ Shared03.fact312 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h718 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h713 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact320 fact321 h718
  exact h713
private theorem fact323 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact325 Shared03.fact95 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact324 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact326 Shared03.fact100 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact325 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact327 Shared03.fact93 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact326 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact338 Shared03.fact123 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact304 Shared03.fact129 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact328 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic91 _ _ _ Shared03.fact315 Shared03.fact116 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact329 : ¬(PreconnectedSpace (sp6)) :=
  have _h732 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h733 : Nonempty Bool := condition251
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h736 : Nonempty TopologyByExample.RigidDendrite := condition213
  have _h737 : Nonempty Bool := condition251
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact331 : LocallyConnectedSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact330 Shared03.fact61 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact332 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact333 : T1Space (sp6) :=
  propLogic57 _ _ _ Shared03.fact316 Shared03.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact336 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact335 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact336 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact335 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact337 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact332 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact339 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact334 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact340 : ¬(DiscreteTopology (sp6)) :=
  propLogic44 _ _ _ Shared03.fact320 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact333 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact342 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic57 _ _ _ Shared03.fact324 Shared03.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact343 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact344 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact329 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact345 : CompactSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact303 Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact346 : LocallyCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact329 Shared03.fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact347 : SigmaCompactSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact322 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact348 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic48 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact349 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic61 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact350 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h778 : Nontrivial TopologyByExample.RigidDendrite := condition237
  have _h779 : Nonempty Bool := condition251
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact309 Shared03.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact351 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact352 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h784 : Nontrivial TopologyByExample.RigidDendrite := condition237
  have _h785 : Nonempty Bool := condition251
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact315 Shared03.fact69 Shared03.fact309 Shared03.fact64 Shared03.fact321 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact354 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact355 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared03.fact303 Shared03.fact39 Shared03.fact313 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact356 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic44 _ _ _ Shared03.fact312 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact357 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact325 Shared03.fact52 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact358 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact326 Shared03.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact359 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact327 Shared03.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact338 Shared03.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact304 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact362 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic57 _ _ _ Shared03.fact315 Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact363 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact364 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic34 _ _ _ Shared03.fact310 Shared03.fact331 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact365 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ _ fact364 Shared03.fact320 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact366 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact365 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact367 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact368 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic4 _ _ Shared03.fact308 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem fact369 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic71 _ _ _ fact368 fact234 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition370 : Nonempty unitInterval := by
  have h823 : Nonempty unitInterval := inferInstance
  exact h823
private theorem fact371 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h822 : Nonempty ℕ := condition138
  have _h824 : Nonempty unitInterval := condition370
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact372 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h827 : Nonempty ℕ := condition138
  have _h828 : Nonempty unitInterval := condition370
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact373 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact157 Shared02.fact255 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact374 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact375 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact109 Shared02.fact296 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact376 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact277 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact377 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic0 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact378 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact303 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact379 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact307 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact380 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact313 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact381 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared00.fact443 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact382 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact276 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact383 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic140 _ _ _ Shared02.fact302 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact384 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact102 Shared01.fact362 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact385 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact386 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact387 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic238 _ _ _ Shared03.fact98 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact388 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact158 Shared01.fact368 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact389 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact178 Shared01.fact376 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact390 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic238 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact391 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic241 _ _ _ Shared03.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact392 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h869 : Nonempty ℕ := condition138
  have _h870 : Nonempty unitInterval := condition370
  propLogic167 _ _ _ _ _ Shared03.fact183 Shared02.fact303 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact393 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact394 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic242 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact116 Shared02.fact290 Shared03.fact79 Shared01.fact364 Shared02.fact275 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact395 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact396 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic240 _ _ _ Shared02.fact103 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact397 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact398 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact92 Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact399 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact95 Shared01.fact357 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact400 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact100 Shared01.fact360 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact401 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact93 Shared01.fact355 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact402 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact123 Shared01.fact383 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact403 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact129 Shared02.fact211 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact404 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic237 _ _ _ Shared03.fact116 Shared02.fact290 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
-- 1110000000000000000000000000000: product(circle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (PreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.RigidRealPower)), @OrderTopology ((Circle) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact25, fact26, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((Circle) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (7 : Nat).testBit i.val) :=
  Core.mk_realises 7 (dec_true fact0) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact28, fact39⟩, realises4⟩
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared02.fact390, Shared02.fact389, Shared02.fact410, fact40, fact41, Shared02.fact412, Shared02.fact416, Shared02.fact417, Shared02.fact419, Shared02.fact414, Shared02.fact405, Shared02.fact413, Shared02.fact406, Shared02.fact388, Shared02.fact395, Shared02.fact383, Shared02.fact409, Shared02.fact382, Shared02.fact411, fact44, fact45, fact46, Shared02.fact398, fact48, Shared02.fact394, fact49, Shared02.fact407, Shared02.fact404, Shared02.fact403, Shared02.fact401, Shared02.fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared02.fact390) (dec_true Shared02.fact389) (dec_true Shared02.fact410) (dec_false fact40) (dec_false fact41) (dec_false Shared02.fact412) (dec_false Shared02.fact416) (dec_false Shared02.fact417) (dec_false Shared02.fact419) (dec_false Shared02.fact414) (dec_false Shared02.fact405) (dec_false Shared02.fact413) (dec_false Shared02.fact406) (dec_true Shared02.fact388) (dec_false Shared02.fact395) (dec_false Shared02.fact383) (dec_false Shared02.fact409) (dec_false Shared02.fact382) (dec_false Shared02.fact411) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false Shared02.fact398) (dec_false fact48) (dec_true Shared02.fact394) (dec_false fact49) (dec_false Shared02.fact407) (dec_false Shared02.fact404) (dec_false Shared02.fact403) (dec_false Shared02.fact401) (dec_false Shared02.fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared02.fact384, Shared02.fact392⟩, realises49⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact51, fact53, fact54, fact61, fact62, fact65, fact59, fact66, fact69, fact72, fact73, fact60, fact58, fact52, fact50, fact57, fact76, fact77, fact80, fact82, fact85, fact86, fact90, fact92, fact67, fact94, fact93, fact100, fact99, fact98, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact51) (dec_true fact53) (dec_true fact54) (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_false fact59) (dec_false fact66) (dec_false fact69) (dec_false fact72) (dec_false fact73) (dec_false fact60) (dec_false fact58) (dec_true fact52) (dec_true fact50) (dec_true fact57) (dec_true fact76) (dec_true fact77) (dec_false fact80) (dec_false fact82) (dec_false fact85) (dec_false fact86) (dec_false fact90) (dec_false fact92) (dec_true fact67) (dec_false fact94) (dec_false fact93) (dec_false fact100) (dec_false fact99) (dec_false fact98) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact101, fact102⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact104, fact105, fact106, fact107, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact108, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact108) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_true fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact136, fact137⟩, realises52⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact141, fact142, fact143, fact144, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact145, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact164, fact165, fact166, fact169, fact168, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact145) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_true fact160) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact168) (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact174, fact175⟩, realises82⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact181, fact182, fact183, fact185, fact187, fact184, fact188, fact189, fact190, fact191, fact179, fact192, fact186, fact193, fact194, fact195, fact196, fact197, fact198, fact178, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact184) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact179) (dec_false fact192) (dec_false fact186) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_true fact178) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact210, fact211⟩, realises84⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact214, fact215, fact216, fact217, fact220, fact219, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact220) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact249, fact250⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact273, fact274, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact286, fact287, fact288, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269) (dec_false fact273) (dec_false fact274) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact292, fact293⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact294, fact295, fact296, fact297, fact300, fact299, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact322, fact321, fact323, fact324, fact325, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact300) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact322) (dec_false fact321) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_true fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact327, fact328⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact329, fact330, fact331, fact332, fact335, fact334, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact335) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact361, fact362⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared03.fact309, fact363, Shared03.fact330, fact365, fact366, Shared03.fact336, Shared03.fact335, Shared03.fact337, Shared03.fact332, Shared03.fact334, Shared03.fact320, Shared03.fact333, Shared03.fact324, fact271, Shared03.fact308, Shared03.fact303, Shared03.fact329, Shared03.fact322, fact272, fact235, fact276, fact367, Shared03.fact321, fact369, Shared03.fact317, Shared03.fact313, Shared03.fact312, Shared03.fact325, Shared03.fact326, Shared03.fact327, Shared03.fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared03.fact309) (dec_true fact363) (dec_true Shared03.fact330) (dec_false fact365) (dec_false fact366) (dec_false Shared03.fact336) (dec_false Shared03.fact335) (dec_false Shared03.fact337) (dec_false Shared03.fact332) (dec_false Shared03.fact334) (dec_false Shared03.fact320) (dec_false Shared03.fact333) (dec_true Shared03.fact324) (dec_true fact271) (dec_true Shared03.fact308) (dec_true Shared03.fact303) (dec_true Shared03.fact329) (dec_true Shared03.fact322) (dec_false fact272) (dec_false fact235) (dec_false fact276) (dec_false fact367) (dec_false Shared03.fact321) (dec_false fact369) (dec_true Shared03.fact317) (dec_false Shared03.fact313) (dec_false Shared03.fact312) (dec_true Shared03.fact325) (dec_true Shared03.fact326) (dec_true Shared03.fact327) (dec_true Shared03.fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared03.fact304, Shared03.fact315⟩, realises155⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact371, fact372, fact373, fact374, fact377, fact376, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact377) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact403, fact404⟩, realises169⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
