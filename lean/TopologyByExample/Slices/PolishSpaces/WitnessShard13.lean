/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp4 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite) × (ℕ)
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic180 _ _ _ _ Shared00.fact149 Shared00.fact160 Shared00.fact174 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact1 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ Shared00.fact174 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact2 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared00.fact185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ _ Shared00.fact158 fact2 Shared00.fact165 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ Shared00.fact166 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h14 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h13 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared00.fact162 Shared00.fact175 h14
  exact h13
private theorem fact7 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact8 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact9 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact10 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact11 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact12 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact13 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact14 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact15 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic18 _ _ _ _ fact14 fact13 fact16 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact18 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic179 _ _ _ fact13 fact17 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact19 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact20 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h31 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic7 _ _ fact19 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact21 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic20 _ _ _ fact10 fact20 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact22 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact23 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact24 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact25 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact26 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact28 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic34 _ _ _ _ fact25 fact26 fact27 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact29 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact30 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact31 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic36 _ _ _ _ _ fact14 fact13 fact29 fact30 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact32 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact33 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact34 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact35 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact36 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact37 : BaireSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact23 fact33 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact38 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  propLogic16 _ _ _ _ _ fact13 fact37 fact36 fact9 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic15 _ _ _ _ fact8 fact26 fact20 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact40 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact40 fact20 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact42 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact43 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic35 _ _ _ _ _ fact40 fact26 fact43 fact20 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ fact7 fact20 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h81 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h80 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact25 fact27 h81
  exact h80
private theorem fact47 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact48 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact49 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact50 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic26 _ _ _ _ fact25 fact48 fact49 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact51 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic27 _ _ _ _ fact25 fact33 fact50 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact52 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ _ fact12 fact34 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact54 : ¬(PreconnectedSpace (sp3)) :=
  have _h95 : Nonempty Unit := inferInstance
  have _h96 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h99 : Nonempty Unit := inferInstance
  have _h100 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact56 : LocallyConnectedSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact97 fact11 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact57 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact54 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic60 _ _ _ fact15 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact59 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic60 _ _ _ fact21 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact61 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact62 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic60 _ _ _ fact22 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ fact28 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact64 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic60 _ _ _ fact31 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact65 : ¬(DiscreteTopology (sp3)) :=
  propLogic60 _ _ _ fact32 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact66 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic60 _ _ _ fact17 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact67 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact68 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact69 : CompactSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact81 fact14 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact70 : LocallyCompactSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact96 fact35 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact71 : SigmaCompactSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact103 fact36 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact72 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic59 _ _ _ Shared00.fact98 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact73 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic141 _ _ _ Shared00.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact74 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h139 : Nonempty Unit := inferInstance
  have _h140 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact106 fact8 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact75 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact74 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact76 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h145 : Nonempty Unit := inferInstance
  have _h146 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact102 fact43 Shared00.fact106 fact8 fact44 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact75 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact78 : TopologyByExample.RigidSpace (sp3) :=
  have _h151 : Nonempty Unit := inferInstance
  have _h152 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact106 fact8 Shared00.fact99 fact40 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ Shared00.fact81 fact14 fact46 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact80 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic60 _ _ _ fact27 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact81 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic60 _ _ _ fact52 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact82 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ fact51 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact83 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ fact50 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact84 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact84 fact53 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic63 _ _ _ Shared00.fact102 fact43 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : ¬(PreconnectedSpace (sp0)) :=
  have h173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h173
  have h172 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h173
    exact (inferInstance))
  let : Nonempty ℕ := h172
  have _h171 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h174 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h179 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h179
  have h178 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h179
    exact (inferInstance))
  let : Nonempty ℕ := h178
  have _h177 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h180 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact89 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact90 : T1Space (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact75 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact91 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact92 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic100 _ _ Shared02.fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact93 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic47 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact94 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact93 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact95 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact94 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact96 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact97 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic54 _ _ _ Shared00.fact128 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact98 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact97 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact145 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact100 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact139 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact101 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact146 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact148 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact143 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : ¬(DiscreteTopology (sp0)) :=
  propLogic54 _ _ _ Shared00.fact127 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact105 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact140 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact107 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact108 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic54 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact109 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ _ fact108 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : RegularSpace (OnePoint (ℕ)) :=
  propLogic170 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact111 : CompactSpace (OnePoint (ℕ)) :=
  propLogic154 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact112 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact113 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact110 fact112 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact114 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact113 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact115 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ fact114 Shared00.fact134 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact117 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact116 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact118 : SigmaCompactSpace (sp0) :=
  propLogic72 _ _ _ fact117 Shared00.fact137 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact119 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact138 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact120 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic80 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact121 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic126 _ _ _ fact120 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact122 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact91 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h253 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h253
  have h252 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h253
    exact (inferInstance))
  let : Nonempty ℕ := h252
  have _h251 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h254 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  propLogic189 _ _ _ _ _ _ _ _ _ _ _ fact122 Shared00.fact119 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact124 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact123 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact125 : Countable (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact40 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h265 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h264 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic148 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact40 Shared02.fact36 h265
    exact h264
private theorem fact127 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic123 _ _ Shared02.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h268 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h263 : FirstCountableTopology (OnePoint (ℕ)) := propLogic41 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact126 fact127 h268
    exact h263
private theorem fact129 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact130 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact129 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact131 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact89 Shared02.fact56 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact132 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact92 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact133 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic166 _ _ _ _ _ _ _ fact130 Shared00.fact123 fact131 fact132 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact135 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact142 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact136 : SecondCountableTopology (sp0) :=
  propLogic72 _ _ _ fact130 Shared00.fact123 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic54 _ _ _ Shared00.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h285 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h280 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact136 fact137 h285
  exact h280
private theorem fact139 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact125 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact140 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact53 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact141 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact140 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact142 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic72 _ _ _ fact141 Shared00.fact121 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact143 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ Shared02.fact51 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact144 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact143 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact145 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic72 _ _ _ fact144 Shared00.fact124 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact146 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic153 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact77 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact147 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact146 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact148 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic72 _ _ _ fact147 Shared00.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact149 : T2Space (OnePoint (ℕ)) :=
  propLogic155 _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact150 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic156 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact59 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact151 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ _ _ _ _ fact111 fact149 fact150 fact89 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact152 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact151 fact127 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact152 fact112 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact153 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact155 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic72 _ _ _ fact154 Shared00.fact115 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact156 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ Shared02.fact47 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact157 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic72 _ _ _ fact156 Shared02.fact47 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact158 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic72 _ _ _ fact157 Shared00.fact144 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact159 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared00.fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact160 : T1Space (sp1) :=
  propLogic72 _ _ _ fact90 fact159 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic177 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact162 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic178 _ _ _ fact89 fact161 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact163 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic126 _ _ _ fact162 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact164 : ¬(DiscreteTopology (sp1)) :=
  propLogic48 _ _ _ fact92 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact165 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact166 : ¬(PreconnectedSpace (sp1)) :=
  propLogic193 _ _ _ _ fact160 fact163 fact165 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp1)))
private theorem fact167 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  propLogic7 _ _ fact166 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact168 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact93 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact145 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact170 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic28 _ _ _ fact160 fact169 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact171 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic54 _ _ _ Shared00.fact128 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact172 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact173 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact139 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact146 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact148 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact143 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact177 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact140 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact178 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact167 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact179 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact166 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact180 : CompactSpace (sp1) :=
  propLogic72 _ _ _ fact111 Shared00.fact108 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact181 : LocallyCompactSpace (sp1) :=
  propLogic72 _ _ _ fact113 Shared00.fact134 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact182 : SigmaCompactSpace (sp1) :=
  propLogic72 _ _ _ fact116 Shared00.fact137 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact183 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ fact162 Shared00.fact127 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic166 _ _ _ _ _ _ _ fact129 Shared00.fact123 fact89 fact92 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact188 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic172 _ _ _ _ fact89 fact90 fact92 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact189 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic51 _ _ _ fact188 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact190 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic83 _ _ _ _ _ fact111 Shared00.fact108 Shared00.fact132 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact191 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic54 _ _ _ Shared00.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact192 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact125 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact140 Shared00.fact121 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact194 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact143 Shared00.fact124 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic72 _ _ _ fact146 Shared00.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic72 _ _ _ fact153 Shared00.fact115 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact197 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic72 _ _ _ fact156 Shared00.fact144 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact198 : ¬(PreconnectedSpace (sp6)) :=
  have _h405 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h407
  have _h406 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h407
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact44 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact199 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h410 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h412 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h412
  have _h411 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h412
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact45 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact200 : LocallyConnectedSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact139 Shared02.fact62 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact201 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic49 _ _ _ Shared02.fact127 Shared02.fact43 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact202 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact201 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact203 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h421 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h423 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h423
  have _h422 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h423
    exact (inferInstance))
  propLogic48 _ _ _ Shared02.fact144 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact204 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h426 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h428 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h428
  have _h427 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h428
    exact (inferInstance))
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact205 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h431 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h433 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h433
  have _h432 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h433
    exact (inferInstance))
  propLogic48 _ _ _ Shared02.fact145 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact206 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h436 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h438 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h438
  have _h437 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h438
    exact (inferInstance))
  propLogic48 _ _ _ Shared02.fact135 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact207 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h441 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h443 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h443
  have _h442 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h443
    exact (inferInstance))
  propLogic48 _ _ _ Shared02.fact142 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact208 : ¬(DiscreteTopology (sp6)) :=
  have h447 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h447
  have _h446 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h447
    exact (inferInstance))
  propLogic50 _ _ Shared02.fact136 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h450 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h452 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h452
  have _h451 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h452
    exact (inferInstance))
  propLogic51 _ _ _ Shared02.fact141 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact210 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h455 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h457
  have _h456 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h457
    exact (inferInstance))
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact131 Shared02.fact40 Shared02.fact68 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact211 : ¬(ContractibleSpace (sp6)) :=
  propLogic54 _ _ _ Shared02.fact46 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic53 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact213 : ¬(CompactSpace (sp6)) :=
  have _h464 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h466 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h466
  have _h465 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h466
    exact (inferInstance))
  propLogic54 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact214 : LocallyCompactSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact138 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact215 : SigmaCompactSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact129 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact216 : BaireSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared02.fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidDendrite)))
private theorem fact217 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact218 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  propLogic16 _ _ _ _ _ Shared02.fact118 fact216 Shared02.fact129 fact217 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidDendrite)))
private theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic55 _ _ _ fact218 Shared02.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ Shared02.fact117 Shared02.fact124 Shared02.fact127 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact221 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic48 _ _ _ fact220 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared02.fact123 Shared02.fact127 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact223 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h485 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h487 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h487
  have _h486 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h487
    exact (inferInstance))
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 fact222 Shared02.fact68 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact224 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact223 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact225 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h492 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h494 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h494
  have _h493 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h494
    exact (inferInstance))
  propLogic238 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 Shared02.fact119 fact222 Shared02.fact68 Shared02.fact47 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h499 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h501
  have _h500 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h501
    exact (inferInstance))
  propLogic53 _ _ _ Shared02.fact71 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact228 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h504 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h506 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h506
  have _h505 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h506
    exact (inferInstance))
  propLogic57 _ _ _ _ _ Shared02.fact111 Shared02.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h509 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h511 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h511
  have _h510 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h511
    exact (inferInstance))
  propLogic51 _ _ _ Shared02.fact120 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact230 : RegularSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact130 Shared02.fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact231 : T1Space (sp6) :=
  propLogic1 _ _ _ Shared02.fact124 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact232 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic3 _ _ _ _ _ fact215 fact230 fact231 fact210 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact234 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact134 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact235 : SecondCountableTopology (sp6) :=
  propLogic1 _ _ _ Shared02.fact119 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact236 : CompletelyNormalSpace (sp6) :=
  have h528 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h528
  have _h527 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h528
    exact (inferInstance))
  propLogic70 _ _ _ Shared02.fact36 Shared02.fact115 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact237 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic12 _ _ _ _ fact235 fact236 fact234 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact238 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact112 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact239 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact125 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact240 : ¬(PreconnectedSpace (sp2)) :=
  have _h536 : Nonempty (ℕ → Bool) := inferInstance
  have _h537 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h540 : Nonempty (ℕ → Bool) := inferInstance
  have _h541 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact242 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact46 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact243 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic59 _ _ _ fact242 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact240 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact245 : T1Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact246 : T1Space (sp2) :=
  propLogic63 _ _ _ fact245 Shared02.fact124 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact144 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact248 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic28 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact143 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact135 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic59 _ _ _ fact252 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact254 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact255 : ¬(DiscreteTopology (sp2)) :=
  propLogic59 _ _ _ fact254 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact256 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact141 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact257 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact258 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact259 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic63 _ _ _ fact258 Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact260 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact241 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact261 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact262 : CompactSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact263 : CompactSpace (sp2) :=
  propLogic63 _ _ _ fact262 Shared02.fact111 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact264 : RegularSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact265 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact266 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact267 : LocallyCompactSpace (sp2) :=
  propLogic63 _ _ _ fact266 Shared02.fact138 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact268 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact269 : SigmaCompactSpace (sp2) :=
  propLogic63 _ _ _ fact268 Shared02.fact129 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact270 : T2Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact272 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact273 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact274 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact270 fact272 fact268 fact273 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact275 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic59 _ _ _ fact274 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact276 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact277 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact276 fact254 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact278 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic65 _ _ _ fact277 fact220 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact279 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h616 : Nonempty (ℕ → Bool) := inferInstance
  have _h617 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ fact279 Shared02.fact117 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact282 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h624 : Nonempty (ℕ → Bool) := inferInstance
  have _h625 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ fact282 Shared02.fact125 fact279 Shared02.fact117 Shared02.fact128 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact285 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact75 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact286 : SecondCountableTopology (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact287 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ _ _ fact285 fact271 fact286 fact254 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact288 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic68 _ _ _ fact287 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact289 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ fact262 Shared02.fact111 Shared02.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact290 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic60 _ _ _ Shared02.fact120 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact291 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact292 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic63 _ _ _ fact291 Shared02.fact132 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact293 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact294 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact293 Shared02.fact133 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact295 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact296 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact295 Shared02.fact134 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact297 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h656 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h655 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact297 h656
    exact h655
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact286 fact298 fact295 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact300 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact299 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic63 _ _ _ fact271 Shared02.fact112 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact302 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic63 _ _ _ fact282 Shared02.fact125 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact303 : ¬(PreconnectedSpace (sp4)) :=
  have _h664 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h666 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h666
  have _h665 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h666
    exact (inferInstance))
  propLogic60 _ _ _ Shared03.fact46 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact304 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h669 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h671 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h671
  have _h670 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h671
    exact (inferInstance))
  propLogic60 _ _ _ Shared03.fact47 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact305 : LocallyConnectedSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact139 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact306 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact127 Shared03.fact45 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h680 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h682 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h682
  have _h681 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h682
    exact (inferInstance))
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact309 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h685 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h687 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h687
  have _h686 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h687
    exact (inferInstance))
  propLogic59 _ _ _ Shared02.fact143 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact310 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h690 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h692 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h692
  have _h691 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h692
    exact (inferInstance))
  propLogic59 _ _ _ Shared02.fact145 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h695 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h697 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h697
  have _h696 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h697
    exact (inferInstance))
  propLogic59 _ _ _ Shared02.fact135 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h700 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h702 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h702
  have _h701 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h702
    exact (inferInstance))
  propLogic59 _ _ _ Shared02.fact142 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact313 : ¬(DiscreteTopology (sp4)) :=
  have h706 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h706
  have _h705 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h706
    exact (inferInstance))
  propLogic50 _ _ Shared02.fact136 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h709 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h711 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h711
  have _h710 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h711
    exact (inferInstance))
  propLogic68 _ _ _ Shared02.fact141 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact315 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h714 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h716 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h716
  have _h715 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h716
    exact (inferInstance))
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact131 Shared03.fact49 Shared03.fact64 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact316 : ¬(ContractibleSpace (sp4)) :=
  propLogic60 _ _ _ Shared03.fact48 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic104 _ _ _ Shared03.fact55 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact318 : CompactSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact111 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact319 : LocallyCompactSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact138 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact320 : SigmaCompactSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact129 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ fact218 Shared03.fact63 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact322 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic59 _ _ _ fact220 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h733 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h735 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h735
  have _h734 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h735
    exact (inferInstance))
  propLogic164 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 fact222 Shared03.fact64 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact323 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact325 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h740 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h742 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h742
  have _h741 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h742
    exact (inferInstance))
  propLogic160 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 Shared02.fact119 fact222 Shared03.fact64 Shared03.fact69 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact327 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h747 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h749 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h749
  have _h748 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h749
    exact (inferInstance))
  propLogic104 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact328 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h752 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h754 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h754
  have _h753 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h754
    exact (inferInstance))
  propLogic115 _ _ _ _ _ Shared02.fact111 Shared02.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact329 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h757 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h759 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h759
  have _h758 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h759
    exact (inferInstance))
  propLogic68 _ _ _ Shared02.fact120 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact330 : RegularSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact130 Shared03.fact66 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact331 : T1Space (sp4) :=
  propLogic21 _ _ _ Shared02.fact124 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact332 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic3 _ _ _ _ _ fact320 fact330 fact331 fact315 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp4)))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact134 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact335 : SecondCountableTopology (sp4) :=
  propLogic21 _ _ _ Shared02.fact119 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact336 : CompletelyNormalSpace (sp4) :=
  have h776 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h776
  have _h775 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h776
    exact (inferInstance))
  propLogic70 _ _ _ Shared03.fact37 Shared02.fact115 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact337 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact335 fact336 fact334 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact112 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact339 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic21 _ _ _ Shared02.fact125 Shared03.fact69 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact340 : ¬(PreconnectedSpace (sp7)) :=
  have _h784 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h786 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h786
  have _h785 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h786
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact341 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h789 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h791 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h791
  have _h790 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h791
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact342 : LocallyConnectedSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact139 Shared02.fact62 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact340 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact344 : T1Space (sp7) :=
  propLogic72 _ _ _ Shared02.fact124 Shared02.fact75 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact144 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact346 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic28 _ _ _ fact344 fact345 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact347 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact348 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact142 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact351 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ Shared02.fact136 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact352 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact353 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic72 _ _ _ Shared02.fact131 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact354 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact341 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact356 : ¬(CompactSpace (sp7)) :=
  propLogic54 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact357 : LocallyCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact138 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact358 : SigmaCompactSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact129 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic54 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact360 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic80 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h832 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h834 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h834
  have _h833 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h834
    exact (inferInstance))
  propLogic77 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 Shared02.fact68 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h839 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h841 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h841
  have _h840 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h841
    exact (inferInstance))
  propLogic225 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact125 Shared02.fact47 Shared02.fact117 Shared02.fact68 Shared02.fact128 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact366 : SecondCountableTopology (sp7) :=
  propLogic72 _ _ _ Shared02.fact119 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact367 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic48 _ _ _ Shared02.fact120 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h852 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h847 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact366 fact367 h852
  exact h847
private theorem fact369 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact132 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact370 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact133 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact371 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact134 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact372 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact146 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact112 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact374 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic72 _ _ _ Shared02.fact125 Shared02.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact375 : ¬(PreconnectedSpace (sp5)) :=
  have _h866 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h868 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h868
  have _h867 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h868
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact376 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h871 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h873 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h873
  have _h872 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h873
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact377 : LocallyConnectedSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact139 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact375 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact379 : T1Space (sp5) :=
  propLogic63 _ _ _ Shared02.fact124 Shared03.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact144 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic28 _ _ _ fact379 fact380 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact382 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact143 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact383 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact385 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact142 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact386 : ¬(DiscreteTopology (sp5)) :=
  propLogic59 _ _ _ Shared02.fact136 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic59 _ _ _ Shared02.fact141 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact388 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic63 _ _ _ Shared02.fact131 Shared03.fact56 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact389 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact376 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact390 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact391 : CompactSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact111 Shared03.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact392 : LocallyCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact138 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact393 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact129 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact394 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic60 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact395 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic96 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact396 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h914 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h916 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h916
  have _h915 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h916
    exact (inferInstance))
  propLogic66 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact117 Shared03.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact396 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact398 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h921 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h923 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h923
  have _h922 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h923
    exact (inferInstance))
  propLogic67 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact125 Shared03.fact69 Shared02.fact117 Shared03.fact64 Shared02.fact128 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact399 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact397 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact400 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic104 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact401 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic110 _ _ _ _ _ Shared02.fact111 Shared03.fact41 Shared02.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic59 _ _ _ Shared02.fact120 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact403 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact132 Shared03.fact53 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact404 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact133 Shared03.fact54 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact405 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact134 Shared03.fact52 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact406 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact146 Shared03.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact112 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact408 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact125 Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact409 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact410 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic21 _ _ _ Shared02.fact118 Shared02.fact140 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact411 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ fact410 Shared02.fact136 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact412 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared02.fact124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
private theorem fact413 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ _ Shared02.fact111 Shared02.fact118 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact414 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic239 _ _ _ _ _ fact412 fact413 Shared02.fact139 Shared02.fact142 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.RigidDendrite)))
private theorem fact415 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ fact222 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact416 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ _ Shared02.fact116 Shared02.fact127 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact417 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h963
  have _h962 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h963
    exact (inferInstance))
  have _h964 : Nonempty unitInterval := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact418 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h968 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h968
  have _h967 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h968
    exact (inferInstance))
  have _h969 : Nonempty unitInterval := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact419 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact62 Shared02.fact175 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact420 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact417 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact421 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact75 Shared02.fact169 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact422 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact187 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact423 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic28 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact424 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact186 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact425 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact188 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact426 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact190 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact427 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact181 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact428 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact164 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact429 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic99 _ _ _ Shared02.fact179 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact430 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact55 Shared02.fact167 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact431 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact418 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact432 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact433 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic234 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact434 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact63 Shared02.fact173 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact435 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact73 Shared02.fact176 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact436 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic234 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact437 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact438 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h1011 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1011
  have _h1010 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1011
    exact (inferInstance))
  have _h1012 : Nonempty unitInterval := inferInstance
  propLogic139 _ _ _ _ _ Shared02.fact68 Shared02.fact186 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact439 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact438 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact440 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic241 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact47 Shared02.fact184 Shared02.fact36 Shared02.fact171 Shared02.fact160 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic14 _ _ fact439 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact442 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic236 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact443 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact444 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact50 Shared02.fact161 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact445 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact52 Shared02.fact163 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact446 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact53 Shared02.fact166 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact447 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact51 Shared02.fact162 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact77 Shared02.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact449 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact39 Shared02.fact154 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact450 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic233 _ _ _ Shared02.fact47 Shared02.fact184 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared00.fact158, Shared00.fact157, Shared00.fact180, fact0, fact1, Shared00.fact182, Shared00.fact186, Shared00.fact187, Shared00.fact188, Shared00.fact184, Shared00.fact173, Shared00.fact183, Shared00.fact174, Shared00.fact156, Shared00.fact164, Shared00.fact152, Shared00.fact179, Shared00.fact151, Shared00.fact181, fact3, Shared00.fact166, fact4, Shared00.fact167, fact5, Shared00.fact163, fact6, Shared00.fact175, Shared00.fact172, Shared00.fact171, Shared00.fact169, Shared00.fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared00.fact158) (dec_true Shared00.fact157) (dec_true Shared00.fact180) (dec_false fact0) (dec_false fact1) (dec_false Shared00.fact182) (dec_false Shared00.fact186) (dec_false Shared00.fact187) (dec_false Shared00.fact188) (dec_false Shared00.fact184) (dec_false Shared00.fact173) (dec_false Shared00.fact183) (dec_false Shared00.fact174) (dec_true Shared00.fact156) (dec_false Shared00.fact164) (dec_false Shared00.fact152) (dec_false Shared00.fact179) (dec_false Shared00.fact151) (dec_false Shared00.fact181) (dec_false fact3) (dec_false Shared00.fact166) (dec_false fact4) (dec_false Shared00.fact167) (dec_false fact5) (dec_true Shared00.fact163) (dec_false fact6) (dec_false Shared00.fact175) (dec_false Shared00.fact172) (dec_false Shared00.fact171) (dec_false Shared00.fact169) (dec_false Shared00.fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared00.fact149, Shared00.fact160⟩, realises49⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact8, fact10, fact11, fact18, fact19, fact21, fact16, fact22, fact28, fact31, fact32, fact17, fact15, fact9, fact7, fact14, fact35, fact36, fact38, fact39, fact41, fact42, fact44, fact45, fact40, fact46, fact27, fact52, fact51, fact50, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact8) (dec_true fact10) (dec_true fact11) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact16) (dec_false fact22) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact17) (dec_false fact15) (dec_true fact9) (dec_true fact7) (dec_true fact14) (dec_true fact35) (dec_true fact36) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_true fact40) (dec_false fact46) (dec_false fact27) (dec_false fact52) (dec_false fact51) (dec_false fact50) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact53, fact43⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact54, fact55, fact56, fact57, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact58, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact58) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact85, fact86⟩, realises52⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact87, fact88, fact95, fact96, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact97, fact106, fact107, fact109, fact115, fact118, fact119, fact121, fact123, fact124, fact133, fact134, fact135, fact138, fact137, fact139, fact142, fact145, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact87) (dec_false fact88) (dec_false fact95) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact97) (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_true fact115) (dec_true fact118) (dec_false fact119) (dec_true fact121) (dec_false fact123) (dec_false fact124) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact138) (dec_false fact137) (dec_false fact139) (dec_true fact142) (dec_true fact145) (dec_true fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact155, fact158⟩, realises82⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact166, fact167, fact168, fact170, fact172, fact169, fact173, fact174, fact175, fact176, fact164, fact177, fact171, fact178, fact179, fact180, fact181, fact182, fact183, fact163, fact184, fact185, fact186, fact187, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact169) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact164) (dec_false fact177) (dec_false fact171) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_true fact163) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact196, fact197⟩, realises84⟩
-- 0010000000001000110000000001111: product(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact219, fact221, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact232, fact233, fact234, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.RigidDendrite) × (ℕ)) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (ℕ)), inferInstance, ⟨fact238, fact239⟩, realises114⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact240, fact241, fact243, fact244, fact248, fact247, fact249, fact250, fact251, fact253, fact255, fact256, fact259, fact260, fact261, fact263, fact267, fact269, fact275, fact278, fact280, fact281, fact283, fact284, fact288, fact289, fact290, fact292, fact294, fact296, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_false fact244) (dec_false fact248) (dec_false fact247) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact256) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_true fact263) (dec_true fact267) (dec_true fact269) (dec_false fact275) (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_false fact284) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact292) (dec_true fact294) (dec_true fact296) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact301, fact302⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact332, fact333, fact334, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact338, fact339⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact340, fact341, fact342, fact343, fact346, fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact368, fact367, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact346) (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact368) (dec_false fact367) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact373, fact374⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact375, fact376, fact377, fact378, fact381, fact380, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact381) (dec_false fact380) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact407, fact408⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared02.fact117, fact409, Shared02.fact139, fact411, fact414, Shared02.fact144, Shared02.fact143, Shared02.fact145, Shared02.fact135, Shared02.fact142, Shared02.fact136, Shared02.fact141, Shared02.fact131, fact217, Shared02.fact116, Shared02.fact111, Shared02.fact138, Shared02.fact129, fact218, fact220, fact222, fact415, Shared02.fact128, fact416, Shared02.fact123, Shared02.fact121, Shared02.fact120, Shared02.fact132, Shared02.fact133, Shared02.fact134, Shared02.fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared02.fact117) (dec_true fact409) (dec_true Shared02.fact139) (dec_false fact411) (dec_false fact414) (dec_false Shared02.fact144) (dec_false Shared02.fact143) (dec_false Shared02.fact145) (dec_false Shared02.fact135) (dec_false Shared02.fact142) (dec_false Shared02.fact136) (dec_false Shared02.fact141) (dec_true Shared02.fact131) (dec_true fact217) (dec_true Shared02.fact116) (dec_true Shared02.fact111) (dec_true Shared02.fact138) (dec_true Shared02.fact129) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact415) (dec_false Shared02.fact128) (dec_false fact416) (dec_true Shared02.fact123) (dec_false Shared02.fact121) (dec_false Shared02.fact120) (dec_true Shared02.fact132) (dec_true Shared02.fact133) (dec_true Shared02.fact134) (dec_true Shared02.fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared02.fact112, Shared02.fact125⟩, realises155⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact417, fact418, fact419, fact420, fact423, fact422, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact423) (dec_false fact422) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_true fact447) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact449, fact450⟩, realises169⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
