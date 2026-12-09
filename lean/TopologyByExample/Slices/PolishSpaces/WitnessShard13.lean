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
  propLogic189 _ _ _ _ Shared02.fact229 Shared02.fact240 Shared02.fact254 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact1 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ Shared02.fact254 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact2 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared02.fact263 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic35 _ _ _ _ Shared02.fact238 fact2 Shared02.fact245 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ Shared02.fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic231 _ _ _ Shared02.fact243 Shared02.fact245 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic58 _ _ _ fact5 Shared02.fact245 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h16 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic21 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared02.fact242 Shared02.fact255 h16
  exact h15
private theorem fact8 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact9 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact10 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact11 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact12 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact13 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact14 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact15 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact16 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact17 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact18 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic57 _ _ _ _ fact15 fact14 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact19 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic188 _ _ _ fact14 fact18 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact20 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact21 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h33 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact22 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic41 _ _ _ fact11 fact21 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact23 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact24 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact25 : T0Space TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact26 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic41 _ _ _ fact25 fact23 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact27 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact28 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic85 _ _ _ _ _ fact15 fact14 fact27 fact28 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact30 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact31 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact32 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact33 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic10 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact34 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact35 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact36 : BaireSpace TopologyByExample.RigidHilbertCube :=
  propLogic10 _ _ _ fact35 fact31 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  propLogic53 _ _ _ _ _ fact14 fact36 fact34 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact38 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic35 _ _ _ _ fact9 fact38 fact21 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic13 _ _ _ fact41 fact28 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact44 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact45 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic9 _ _ _ fact35 fact44 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact46 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact47 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic86 _ _ _ _ _ fact46 fact38 fact47 fact30 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic58 _ _ _ fact49 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact51 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h93 : (SecondCountableTopology TopologyByExample.RigidHilbertCube) → (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidHilbertCube := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)
  have h90 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic21 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact45 fact51 h93
  exact h90
private theorem fact53 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact54 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact55 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact56 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic46 _ _ _ _ fact45 fact54 fact55 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact57 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic48 _ _ _ _ fact45 fact31 fact56 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact58 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact59 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic10 _ _ _ fact13 fact32 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact60 : ¬(PreconnectedSpace (sp3)) :=
  have _h107 : Nonempty Unit := inferInstance
  have _h108 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact61 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h111 : Nonempty Unit := inferInstance
  have _h112 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact62 : LocallyConnectedSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact184 fact12 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact63 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact64 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic44 _ _ _ fact16 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact65 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact66 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic44 _ _ _ fact22 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact67 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic44 _ _ _ fact17 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact68 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact70 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic44 _ _ _ fact29 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact71 : ¬(DiscreteTopology (sp3)) :=
  propLogic44 _ _ _ fact30 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact72 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic44 _ _ _ fact18 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact73 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact74 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact75 : CompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact168 fact15 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact76 : LocallyCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact183 fact33 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact77 : SigmaCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact190 fact34 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact78 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic51 _ _ _ Shared03.fact185 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic163 _ _ _ Shared03.fact182 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h151 : Nonempty Unit := inferInstance
  have _h152 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact195 fact9 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h157 : Nonempty Unit := inferInstance
  have _h158 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact189 fact46 Shared03.fact195 fact9 fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact84 : TopologyByExample.RigidSpace (sp3) :=
  have _h163 : Nonempty Unit := inferInstance
  have _h164 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  propLogic225 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact195 fact9 Shared03.fact186 fact24 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact85 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic220 _ _ _ _ _ Shared03.fact168 fact15 fact52 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact86 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic44 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic44 _ _ _ fact58 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact88 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ fact57 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact89 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ fact56 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact90 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ fact55 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact91 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact171 fact59 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact92 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact189 fact46 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact93 : ¬(PreconnectedSpace (sp0)) :=
  have h185 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h185
  have h184 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h185
    exact (inferInstance))
  let : Nonempty ℕ := h184
  have _h183 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h186 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic61 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact94 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h191 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h191
  have h190 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h191
    exact (inferInstance))
  let : Nonempty ℕ := h190
  have _h189 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h192 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact95 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact437 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact96 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact97 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic64 _ _ _ Shared01.fact233 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact98 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact247 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact100 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact101 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact248 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact250 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact245 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : ¬(DiscreteTopology (sp0)) :=
  propLogic64 _ _ _ Shared01.fact232 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact105 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact243 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact107 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact108 : ¬(CompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact402 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : LocallyCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact433 Shared01.fact237 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : SigmaCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact451 Shared01.fact240 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact241 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact112 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic154 _ _ _ Shared00.fact430 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h233 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h233
  have h232 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h233
    exact (inferInstance))
  let : Nonempty ℕ := h232
  have _h231 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h234 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact452 Shared01.fact225 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact115 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact447 Shared01.fact228 Shared00.fact442 Shared00.fact423 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact117 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic115 _ _ _ Shared01.fact244 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact118 : SecondCountableTopology (sp0) :=
  propLogic70 _ _ _ Shared00.fact447 Shared01.fact228 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact119 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic64 _ _ _ Shared01.fact234 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h249 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h244 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic21 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact118 fact119 h249
  exact h244
private theorem fact121 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact230 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact122 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact426 Shared01.fact226 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact123 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact418 Shared01.fact229 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact124 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact459 Shared01.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact125 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact415 Shared01.fact221 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact126 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic70 _ _ _ Shared00.fact449 Shared01.fact246 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact127 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared01.fact239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact128 : T1Space (sp1) :=
  propLogic70 _ _ _ Shared03.fact147 fact127 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact129 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic154 _ _ _ Shared03.fact143 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact130 : ¬(DiscreteTopology (sp1)) :=
  propLogic74 _ _ _ Shared03.fact135 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact131 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact132 : ¬(PreconnectedSpace (sp1)) :=
  propLogic202 _ _ _ _ fact128 fact129 fact131 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact134 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic74 _ _ _ Shared03.fact149 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact247 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact136 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic0 _ _ _ fact128 fact135 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact137 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic64 _ _ _ Shared01.fact233 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact138 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact140 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact248 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact250 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact245 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact143 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact243 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact144 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact146 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact109 Shared01.fact215 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact147 : LocallyCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact145 Shared01.fact237 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact148 : SigmaCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact155 Shared01.fact240 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact149 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic74 _ _ _ Shared03.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact143 Shared01.fact232 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact152 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic179 _ _ _ _ _ _ _ Shared03.fact153 Shared01.fact228 Shared03.fact118 Shared03.fact135 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact153 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic113 _ _ _ Shared03.fact152 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact155 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared03.fact109 Shared01.fact215 Shared01.fact231 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact156 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic64 _ _ _ Shared01.fact234 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact157 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic64 _ _ _ Shared01.fact230 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact158 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact137 Shared01.fact226 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact159 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact130 Shared01.fact229 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact160 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact164 Shared01.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact161 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact126 Shared01.fact221 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact162 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact154 Shared01.fact246 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact163 : ¬(PreconnectedSpace (sp6)) :=
  have _h335 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h337 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h337
  have _h336 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h337
    exact (inferInstance))
  propLogic64 _ _ _ Shared02.fact43 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h340 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h342 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h342
  have _h341 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h342
    exact (inferInstance))
  propLogic64 _ _ _ Shared02.fact44 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact165 : LocallyConnectedSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact391 Shared03.fact296 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact166 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ Shared03.fact381 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact167 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic112 _ _ _ fact166 Shared02.fact42 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact167 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h353 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h355 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h355
  have _h354 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h355
    exact (inferInstance))
  propLogic74 _ _ _ Shared03.fact397 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h358 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h360 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h360
  have _h359 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h360
    exact (inferInstance))
  propLogic74 _ _ _ Shared03.fact396 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h363 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h365 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h365
  have _h364 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h365
    exact (inferInstance))
  propLogic74 _ _ _ Shared03.fact398 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h368 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h370 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h370
  have _h369 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h370
    exact (inferInstance))
  propLogic74 _ _ _ Shared03.fact393 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h373 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h375 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h375
  have _h374 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h375
    exact (inferInstance))
  propLogic74 _ _ _ Shared03.fact395 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact174 : ¬(DiscreteTopology (sp6)) :=
  have h379 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h379
  have _h378 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h379
    exact (inferInstance))
  propLogic49 _ _ Shared03.fact381 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact175 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h382 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h384 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h384
  have _h383 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h384
    exact (inferInstance))
  propLogic113 _ _ _ Shared03.fact394 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact176 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h387 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h389 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h389
  have _h388 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h389
    exact (inferInstance))
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact385 Shared03.fact120 Shared03.fact314 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact177 : ¬(ContractibleSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact45 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact178 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic115 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact179 : ¬(CompactSpace (sp6)) :=
  have _h396 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h398 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h398
  have _h397 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h398
    exact (inferInstance))
  propLogic64 _ _ _ Shared03.fact134 («conditional_rule.product-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact180 : LocallyCompactSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact390 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact181 : SigmaCompactSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact383 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact182 : BaireSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact365 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidDendrite)))
private theorem fact183 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact184 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  propLogic53 _ _ _ _ _ Shared03.fact371 fact182 Shared03.fact383 fact183 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.RigidDendrite)))
private theorem fact185 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic87 _ _ _ fact184 Shared03.fact304 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact186 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ Shared03.fact370 Shared03.fact377 fact166 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact187 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic74 _ _ _ fact186 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact188 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared03.fact379 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ _ fact188 Shared03.fact375 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h419 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h421
  have _h420 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h421
    exact (inferInstance))
  propLogic244 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 fact189 Shared03.fact314 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact191 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact192 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h426 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h428 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h428
  have _h427 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h428
    exact (inferInstance))
  propLogic245 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 Shared03.fact372 fact189 Shared03.fact314 Shared03.fact121 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact194 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h433 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h435 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h435
  have _h434 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h435
    exact (inferInstance))
  propLogic115 _ _ _ Shared02.fact71 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact195 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h438 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h440 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h440
  have _h439 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h440
    exact (inferInstance))
  propLogic117 _ _ _ _ _ Shared03.fact364 Shared03.fact374 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact196 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h443 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h445 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h445
  have _h444 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h445
    exact (inferInstance))
  propLogic113 _ _ _ Shared03.fact373 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact197 : RegularSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact384 Shared02.fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact198 : T1Space (sp6) :=
  propLogic10 _ _ _ Shared03.fact377 Shared03.fact146 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact199 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic29 _ _ _ _ _ fact181 fact197 fact198 fact176 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact200 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact388 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact202 : SecondCountableTopology (sp6) :=
  propLogic10 _ _ _ Shared03.fact372 Shared03.fact160 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact203 : CompletelyNormalSpace (sp6) :=
  have h462 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h462
  have _h461 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h462
    exact (inferInstance))
  propLogic108 _ _ _ Shared03.fact110 Shared03.fact368 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic20 _ _ _ _ fact202 fact203 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact365 Shared03.fact280 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact206 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic10 _ _ _ Shared03.fact376 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact207 : ¬(PreconnectedSpace (sp2)) :=
  have _h470 : Nonempty (ℕ → Bool) := inferInstance
  have _h471 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h474 : Nonempty (ℕ → Bool) := inferInstance
  have _h475 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact209 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact255 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact210 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact211 : T1Space (sp2) :=
  propLogic60 _ _ _ Shared03.fact240 Shared03.fact377 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact214 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact396 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact215 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact398 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact393 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact259 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact218 : ¬(DiscreteTopology (sp2)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact219 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact394 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact220 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic60 _ _ _ Shared01.fact350 Shared03.fact385 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact221 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact222 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact223 : CompactSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact197 Shared03.fact364 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact224 : LocallyCompactSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact252 Shared03.fact390 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact225 : SigmaCompactSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact264 Shared03.fact383 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact301 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact227 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic54 _ _ _ Shared03.fact242 fact186 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact228 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h516 : Nonempty (ℕ → Bool) := inferInstance
  have _h517 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact213 Shared03.fact370 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact229 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact230 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h522 : Nonempty (ℕ → Bool) := inferInstance
  have _h523 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact214 Shared03.fact376 Shared03.fact213 Shared03.fact370 Shared03.fact382 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact232 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic47 _ _ _ Shared03.fact306 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact233 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic220 _ _ _ _ _ Shared03.fact197 Shared03.fact364 Shared03.fact374 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact234 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic44 _ _ _ Shared03.fact373 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact235 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic60 _ _ _ Shared01.fact344 Shared03.fact386 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact236 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic60 _ _ _ Shared01.fact348 Shared03.fact387 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact237 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact223 Shared03.fact388 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic60 _ _ _ Shared01.fact372 Shared03.fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact200 Shared03.fact365 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact240 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic60 _ _ _ Shared03.fact214 Shared03.fact376 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact241 : ¬(PreconnectedSpace (sp4)) :=
  have _h546 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h548 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h548
  have _h547 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h548
    exact (inferInstance))
  propLogic44 _ _ _ Shared03.fact11 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h551 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h553 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h553
  have _h552 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h553
    exact (inferInstance))
  propLogic44 _ _ _ Shared03.fact12 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact243 : LocallyConnectedSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact391 Shared03.fact27 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic134 _ _ _ fact166 Shared03.fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h562 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h564 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h564
  have _h563 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h564
    exact (inferInstance))
  propLogic51 _ _ _ Shared03.fact397 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact247 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h567 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h569 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h569
  have _h568 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h569
    exact (inferInstance))
  propLogic51 _ _ _ Shared03.fact396 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact248 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h572 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h574 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h574
  have _h573 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h574
    exact (inferInstance))
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h577 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h579 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h579
  have _h578 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h579
    exact (inferInstance))
  propLogic51 _ _ _ Shared03.fact393 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h582 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h584 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h584
  have _h583 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h584
    exact (inferInstance))
  propLogic51 _ _ _ Shared03.fact395 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact251 : ¬(DiscreteTopology (sp4)) :=
  have h588 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h588
  have _h587 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h588
    exact (inferInstance))
  propLogic49 _ _ Shared03.fact381 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h591 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h593 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h593
  have _h592 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h593
    exact (inferInstance))
  propLogic47 _ _ _ Shared03.fact394 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact253 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  have _h596 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h598 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h598
  have _h597 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h598
    exact (inferInstance))
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact385 Shared03.fact14 Shared03.fact30 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact254 : ¬(ContractibleSpace (sp4)) :=
  propLogic44 _ _ _ Shared03.fact13 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic50 _ _ _ Shared03.fact20 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact256 : CompactSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact364 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact257 : LocallyCompactSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact390 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact258 : SigmaCompactSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact383 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic54 _ _ _ fact184 Shared03.fact29 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact260 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic51 _ _ _ fact186 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h615 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h617 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h617
  have _h616 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h617
    exact (inferInstance))
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 fact189 Shared03.fact30 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact263 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h622 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h624 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h624
  have _h623 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h624
    exact (inferInstance))
  propLogic173 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 Shared03.fact372 fact189 Shared03.fact30 Shared03.fact35 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact265 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h629 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h631 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h631
  have _h630 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h631
    exact (inferInstance))
  propLogic50 _ _ _ Shared03.fact33 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact266 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h634 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h636 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h636
  have _h635 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h636
    exact (inferInstance))
  propLogic146 _ _ _ _ _ Shared03.fact364 Shared03.fact374 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h639 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h641 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h641
  have _h640 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h641
    exact (inferInstance))
  propLogic47 _ _ _ Shared03.fact373 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact268 : RegularSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact384 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact269 : T1Space (sp4) :=
  propLogic43 _ _ _ Shared03.fact377 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact270 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic29 _ _ _ _ _ fact258 fact268 fact269 fact253 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact271 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp4)))
private theorem fact272 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact388 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact273 : SecondCountableTopology (sp4) :=
  propLogic43 _ _ _ Shared03.fact372 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact274 : CompletelyNormalSpace (sp4) :=
  have h658 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h658
  have _h657 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h658
    exact (inferInstance))
  propLogic108 _ _ _ Shared03.fact3 Shared03.fact368 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic20 _ _ _ _ fact273 fact274 fact272 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact365 Shared03.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact277 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact376 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact278 : ¬(PreconnectedSpace (sp7)) :=
  have _h666 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h668 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h668
  have _h667 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h668
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h671 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h673
  have _h672 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h673
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact280 : LocallyConnectedSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact391 Shared03.fact296 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact281 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact282 : T1Space (sp7) :=
  propLogic70 _ _ _ Shared03.fact377 Shared03.fact146 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact284 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact285 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact396 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact398 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact393 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact289 : ¬(DiscreteTopology (sp7)) :=
  propLogic74 _ _ _ Shared03.fact381 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact290 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact394 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact291 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic70 _ _ _ Shared03.fact385 Shared03.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact292 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact293 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact294 : ¬(CompactSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact134 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact295 : LocallyCompactSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact390 Shared03.fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact296 : SigmaCompactSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact383 Shared03.fact311 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic64 _ _ _ Shared03.fact304 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact298 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic76 _ _ _ Shared03.fact303 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h714 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h716 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h716
  have _h715 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h716
    exact (inferInstance))
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 Shared03.fact314 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact301 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h721 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h723 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h723
  have _h722 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h723
    exact (inferInstance))
  propLogic232 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact376 Shared03.fact121 Shared03.fact370 Shared03.fact314 Shared03.fact382 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact303 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic115 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact304 : SecondCountableTopology (sp7) :=
  propLogic70 _ _ _ Shared03.fact372 Shared03.fact160 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact305 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic74 _ _ _ Shared03.fact373 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h734 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h729 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic21 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact304 fact305 h734
  exact h729
private theorem fact307 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact386 Shared03.fact131 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact308 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact387 Shared03.fact136 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact309 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact388 Shared03.fact129 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact310 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact399 Shared03.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact365 Shared03.fact280 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact312 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic70 _ _ _ Shared03.fact376 Shared03.fact121 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact313 : ¬(PreconnectedSpace (sp5)) :=
  have _h748 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h750 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h750
  have _h749 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h750
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h753 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h755 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h755
  have _h754 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h755
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact315 : LocallyConnectedSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact391 Shared03.fact27 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact316 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact317 : T1Space (sp5) :=
  propLogic60 _ _ _ Shared03.fact377 Shared03.fact39 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact319 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact320 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact396 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact321 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact393 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact324 : ¬(DiscreteTopology (sp5)) :=
  propLogic51 _ _ _ Shared03.fact381 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic51 _ _ _ Shared03.fact394 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact326 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic60 _ _ _ Shared03.fact385 Shared03.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact327 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact328 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact313 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact329 : CompactSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact364 Shared03.fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact330 : LocallyCompactSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact390 Shared03.fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact331 : SigmaCompactSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact383 Shared03.fact36 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact332 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact29 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact333 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic63 _ _ _ Shared03.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h796 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h798 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h798
  have _h797 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h798
    exact (inferInstance))
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact370 Shared03.fact30 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact335 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact336 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h803 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have h805 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h805
  have _h804 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h805
    exact (inferInstance))
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact376 Shared03.fact35 Shared03.fact370 Shared03.fact30 Shared03.fact382 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact339 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact364 Shared03.fact7 Shared03.fact374 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact340 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic51 _ _ _ Shared03.fact373 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact341 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact386 Shared03.fact18 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact342 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact387 Shared03.fact19 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact343 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact388 Shared03.fact17 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact344 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact399 Shared03.fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact365 Shared03.fact4 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact346 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic60 _ _ _ Shared03.fact376 Shared03.fact35 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact347 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact348 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic43 _ _ _ Shared03.fact371 Shared03.fact392 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ fact348 Shared03.fact381 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact350 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact351 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact352 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic4 _ _ Shared03.fact369 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic58 _ _ _ fact352 fact166 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact354 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h843 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h843
  have _h842 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h843
    exact (inferInstance))
  have _h844 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h848 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h848
  have _h847 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h848
    exact (inferInstance))
  have _h849 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact356 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact296 Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact357 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact358 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact146 Shared03.fact99 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact359 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact92 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact360 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic0 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact361 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact102 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact362 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact104 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact363 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact107 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact364 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared02.fact318 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact365 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact91 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact366 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic135 _ _ _ Shared03.fact101 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact367 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact140 Shared02.fact304 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact368 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact369 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact370 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic241 _ _ _ Shared03.fact134 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact371 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact297 Shared02.fact310 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact372 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact311 Shared02.fact313 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact373 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic241 _ _ _ Shared03.fact304 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact374 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic246 _ _ _ Shared03.fact303 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact375 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h891 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h891
  have _h890 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h891
    exact (inferInstance))
  have _h892 : Nonempty unitInterval := inferInstance
  propLogic161 _ _ _ _ _ Shared03.fact314 Shared03.fact102 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact376 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact377 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact121 Shared03.fact61 Shared03.fact110 Shared02.fact308 Shared03.fact60 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact378 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic6 _ _ fact376 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact379 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic243 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact380 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact381 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact128 Shared02.fact299 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact382 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact131 Shared02.fact301 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact383 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact136 Shared02.fact303 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact384 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact129 Shared02.fact300 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact385 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact163 Shared02.fact325 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact386 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact280 Shared03.fact47 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact387 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic240 _ _ _ Shared03.fact121 Shared03.fact61 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared02.fact238, Shared02.fact237, Shared02.fact257, fact0, fact1, Shared02.fact259, Shared02.fact264, Shared02.fact265, Shared02.fact266, Shared02.fact261, Shared02.fact253, Shared02.fact260, Shared02.fact254, Shared02.fact236, Shared02.fact244, Shared02.fact232, Shared02.fact256, Shared02.fact231, Shared02.fact258, fact3, Shared02.fact246, fact4, Shared02.fact247, fact6, Shared02.fact243, fact7, Shared02.fact255, Shared02.fact252, Shared02.fact251, Shared02.fact249, Shared02.fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared02.fact238) (dec_true Shared02.fact237) (dec_true Shared02.fact257) (dec_false fact0) (dec_false fact1) (dec_false Shared02.fact259) (dec_false Shared02.fact264) (dec_false Shared02.fact265) (dec_false Shared02.fact266) (dec_false Shared02.fact261) (dec_false Shared02.fact253) (dec_false Shared02.fact260) (dec_false Shared02.fact254) (dec_true Shared02.fact236) (dec_false Shared02.fact244) (dec_false Shared02.fact232) (dec_false Shared02.fact256) (dec_false Shared02.fact231) (dec_false Shared02.fact258) (dec_false fact3) (dec_false Shared02.fact246) (dec_false fact4) (dec_false Shared02.fact247) (dec_false fact6) (dec_true Shared02.fact243) (dec_false fact7) (dec_false Shared02.fact255) (dec_false Shared02.fact252) (dec_false Shared02.fact251) (dec_false Shared02.fact249) (dec_false Shared02.fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared02.fact229, Shared02.fact240⟩, realises49⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact9, fact11, fact12, fact19, fact20, fact22, fact17, fact23, fact26, fact29, fact30, fact18, fact16, fact10, fact8, fact15, fact33, fact34, fact37, fact39, fact42, fact43, fact48, fact50, fact24, fact52, fact51, fact58, fact57, fact56, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact9) (dec_true fact11) (dec_true fact12) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact17) (dec_false fact23) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_false fact18) (dec_false fact16) (dec_true fact10) (dec_true fact8) (dec_true fact15) (dec_true fact33) (dec_true fact34) (dec_false fact37) (dec_false fact39) (dec_false fact42) (dec_false fact43) (dec_false fact48) (dec_false fact50) (dec_true fact24) (dec_false fact52) (dec_false fact51) (dec_false fact58) (dec_false fact57) (dec_false fact56) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact59, fact46⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact60, fact61, fact62, fact63, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact64, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact64) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact91, fact92⟩, realises52⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact93, fact94, fact95, fact96, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact97, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact120, fact119, fact121, fact122, fact123, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact97) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact120) (dec_false fact119) (dec_false fact121) (dec_true fact122) (dec_true fact123) (dec_true fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact125, fact126⟩, realises82⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact132, fact133, fact134, fact136, fact138, fact135, fact139, fact140, fact141, fact142, fact130, fact143, fact137, fact144, fact145, fact146, fact147, fact148, fact149, fact129, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact135) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact130) (dec_false fact143) (dec_false fact137) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_true fact129) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact161, fact162⟩, realises84⟩
-- 0010000000001000110000000001111: product(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (ℕ))) := ⟨fact163, fact164, fact165, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact185, fact187, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact199, fact200, fact201, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.RigidDendrite) × (ℕ)) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_false fact185) (dec_false fact187) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact199) (dec_true fact200) (dec_true fact201) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (ℕ)), inferInstance, ⟨fact205, fact206⟩, realises114⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact207, fact208, fact209, fact210, fact213, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact213) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact239, fact240⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact270, fact271, fact272, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact276, fact277⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact278, fact279, fact280, fact281, fact284, fact283, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact306, fact305, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact284) (dec_false fact283) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact306) (dec_false fact305) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact311, fact312⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact313, fact314, fact315, fact316, fact319, fact318, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact319) (dec_false fact318) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact345, fact346⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared03.fact370, fact347, Shared03.fact391, fact349, fact350, Shared03.fact397, Shared03.fact396, Shared03.fact398, Shared03.fact393, Shared03.fact395, Shared03.fact381, Shared03.fact394, Shared03.fact385, fact183, Shared03.fact369, Shared03.fact364, Shared03.fact390, Shared03.fact383, fact184, fact186, fact189, fact351, Shared03.fact382, fact353, Shared03.fact378, Shared03.fact374, Shared03.fact373, Shared03.fact386, Shared03.fact387, Shared03.fact388, Shared03.fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared03.fact370) (dec_true fact347) (dec_true Shared03.fact391) (dec_false fact349) (dec_false fact350) (dec_false Shared03.fact397) (dec_false Shared03.fact396) (dec_false Shared03.fact398) (dec_false Shared03.fact393) (dec_false Shared03.fact395) (dec_false Shared03.fact381) (dec_false Shared03.fact394) (dec_true Shared03.fact385) (dec_true fact183) (dec_true Shared03.fact369) (dec_true Shared03.fact364) (dec_true Shared03.fact390) (dec_true Shared03.fact383) (dec_false fact184) (dec_false fact186) (dec_false fact189) (dec_false fact351) (dec_false Shared03.fact382) (dec_false fact353) (dec_true Shared03.fact378) (dec_false Shared03.fact374) (dec_false Shared03.fact373) (dec_true Shared03.fact386) (dec_true Shared03.fact387) (dec_true Shared03.fact388) (dec_true Shared03.fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared03.fact365, Shared03.fact376⟩, realises155⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact354, fact355, fact356, fact357, fact360, fact359, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact360) (dec_false fact359) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_true fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact386, fact387⟩, realises169⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
