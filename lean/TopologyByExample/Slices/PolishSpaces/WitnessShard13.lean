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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp1 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp2 := TopologyByExample.PolishLineGap.Space ⊕ unitInterval
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp4 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp5 := TopologyByExample.PolishLineGap.Space ⊕ Unit
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp8 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp9 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic222 _ _ _ _ Shared00.fact327 Shared00.fact335 Shared00.fact347 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact1 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic2 _ _ Shared00.fact347 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact2 : T1Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ Shared00.fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic33 _ _ _ _ Shared00.fact333 fact2 Shared00.fact355 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ _ Shared00.fact323 Shared00.fact355 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic263 _ _ _ Shared00.fact323 Shared00.fact355 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ _ fact6 Shared00.fact355 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h18 : (SecondCountableTopology TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)
  have h17 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared00.fact338 Shared00.fact348 h18
  exact h17
private theorem fact9 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact10 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact11 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact12 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact13 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact14 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact15 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact16 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact19 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic22 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic104 _ _ _ fact15 fact19 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact21 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition22 : Nonempty TopologyByExample.RigidHilbertCube := by
  have h35 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  exact h35
private theorem fact23 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h36 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact24 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic30 _ _ _ fact12 fact23 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact25 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact26 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact27 : T0Space TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact28 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic30 _ _ _ fact27 fact25 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact29 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact30 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact31 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic278 _ _ _ _ _ fact16 fact15 fact29 fact30 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact32 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact33 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact34 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact35 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic5 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact36 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  have _h62 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact38 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic33 _ _ _ _ fact10 fact38 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic20 _ _ _ fact41 fact30 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact44 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact45 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact46 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic12 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ _ fact26 fact23 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic104 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic7 _ _ _ fact49 fact23 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact51 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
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
  have h90 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact46 fact51 h93
  exact h90
private theorem fact53 : NormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic12 _ _ _ fact16 fact15 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact54 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact55 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic13 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact57 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact58 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact59 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic11 _ _ _ _ fact46 fact58 fact54 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic5 _ _ _ fact14 fact34 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact61 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty Unit := by
  have h111 : Nonempty Unit := inferInstance
  exact h111
private theorem fact63 : ¬(PreconnectedSpace (sp4)) :=
  have _h112 : Nonempty Unit := condition62
  have _h113 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact64 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h116 : Nonempty Unit := condition62
  have _h117 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact65 : LocallyConnectedSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact152 fact13 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact66 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact67 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic37 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic37 _ _ _ fact24 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact70 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic37 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic37 _ _ _ fact25 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ fact28 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact73 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic37 _ _ _ fact31 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact74 : ¬(DiscreteTopology (sp4)) :=
  propLogic37 _ _ _ fact32 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact75 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic37 _ _ _ fact19 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact76 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact78 : CompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact139 fact16 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : LocallyCompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact151 fact35 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact80 : SigmaCompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact160 fact36 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact81 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic42 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact82 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic204 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nontrivial TopologyByExample.RigidHilbertCube := by
  have h157 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  exact h157
private theorem fact84 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h156 : Nonempty Unit := condition62
  have _h158 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact85 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h163 : Nonempty Unit := condition62
  have _h164 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact159 fact61 Shared02.fact162 fact10 fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact88 : TopologyByExample.RigidSpace (sp4) :=
  have _h169 : Nonempty Unit := condition62
  have _h170 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic264 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact162 fact10 Shared02.fact156 fact26 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact89 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared02.fact139 fact16 fact52 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact90 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic37 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact91 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic37 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact92 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ fact55 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact93 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ fact59 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact94 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic37 _ _ _ fact54 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact95 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact142 fact60 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact96 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact159 fact61 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h189 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition98 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h191 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h191
private theorem fact99 : ¬(PreconnectedSpace (sp0)) :=
  have _h190 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h192 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact100 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h195 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h196 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact101 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact64 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic63 _ _ _ Shared01.fact302 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact310 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact315 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact107 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact316 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact318 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact71 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : ¬(DiscreteTopology (sp0)) :=
  propLogic61 _ _ _ Shared01.fact61 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact111 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact311 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact112 : ¬(ContractibleSpace (sp0)) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact113 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact114 : ¬(CompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact115 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact49 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact51 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact117 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact69 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact118 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic173 _ _ _ Shared01.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h236 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h236
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h235 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h237 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact76 Shared01.fact292 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h242 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h243 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact72 Shared01.fact295 Shared01.fact76 Shared01.fact292 Shared01.fact55 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic121 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact125 : SecondCountableTopology (sp0) :=
  propLogic60 _ _ _ Shared01.fact58 Shared01.fact296 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic63 _ _ _ Shared01.fact303 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h254 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h249 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact125 fact126 h254
  exact h249
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact299 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact129 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact62 Shared01.fact293 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact130 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact57 Shared01.fact298 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact131 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact77 Shared01.fact317 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact132 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact54 Shared01.fact290 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact133 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic60 _ _ _ Shared01.fact72 Shared01.fact295 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty ℕ := by
  have h270 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h270
  have h269 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h270
    exact (inferInstance))
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h271 : Nonempty ℕ := condition134
  let : Nonempty ℕ := h271
  have h268 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h268
private theorem fact136 : ¬(PreconnectedSpace (sp1)) :=
  have _h272 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition135
  have _h273 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic54 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact137 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h276 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition135
  have _h277 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact138 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact348 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact139 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic63 _ _ _ Shared01.fact302 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact310 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact143 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact315 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact144 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact316 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact318 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact146 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact313 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact147 : ¬(DiscreteTopology (sp1)) :=
  propLogic63 _ _ _ Shared01.fact301 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact148 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact311 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact149 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact151 : ¬(CompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact304 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact152 : LocallyCompactSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact344 Shared01.fact305 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact153 : SigmaCompactSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact359 Shared01.fact314 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact309 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact155 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic173 _ _ _ Shared02.fact329 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h316 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition135
  have _h317 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact360 Shared01.fact292 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic210 _ _ _ _ _ _ _ Shared02.fact333 Shared01.fact296 Shared02.fact354 Shared02.fact319 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic123 _ _ _ Shared01.fact312 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact161 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ Shared02.fact333 Shared01.fact296 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic63 _ _ _ Shared01.fact303 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h332 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h327 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact161 fact162 h332
  exact h327
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact299 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact165 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact323 Shared01.fact293 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact313 Shared01.fact298 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact371 Shared01.fact317 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact310 Shared01.fact290 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ Shared02.fact356 Shared01.fact295 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (ℕ → Bool) := by
  have h346 : Nonempty (ℕ → Bool) := inferInstance
  exact h346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty TopologyByExample.RigidDendrite := by
  have h348 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h348
private theorem fact172 : ¬(PreconnectedSpace (sp3)) :=
  have _h347 : Nonempty (ℕ → Bool) := condition170
  have _h349 : Nonempty TopologyByExample.RigidDendrite := condition171
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact173 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h352 : Nonempty (ℕ → Bool) := condition170
  have _h353 : Nonempty TopologyByExample.RigidDendrite := condition171
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact174 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact175 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact176 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
private theorem fact177 : T1Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
private theorem fact178 : T1Space (sp3) :=
  propLogic53 _ _ _ Shared03.fact61 fact177 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact179 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
private theorem fact180 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
private theorem fact181 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic23 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact182 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
private theorem fact183 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h370 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h369 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact182 fact183 h370
  exact h369
private theorem fact185 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ _ fact181 fact185 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic37 _ _ _ fact186 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact188 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic13 _ _ _ fact178 fact187 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact189 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
private theorem fact190 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact191 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic50 _ _ _ fact190 fact185 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact192 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic37 _ _ _ fact191 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact193 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact194 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic37 _ _ _ fact193 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact195 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ fact182 fact177 fact183 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact198 : ¬(DiscreteTopology (sp3)) :=
  propLogic42 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact199 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
private theorem fact200 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact201 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact202 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
private theorem fact203 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic279 _ _ _ _ _ fact200 fact202 fact177 fact195 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact204 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic37 _ _ _ fact203 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact205 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
private theorem fact206 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic53 _ _ _ Shared03.fact76 fact205 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact207 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact208 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact172 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact209 : CompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact44 fact199 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact210 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact211 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic5 _ _ _ fact202 fact210 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact212 : LocallyCompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact81 fact211 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact213 : SigmaCompactSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact96 fact200 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact214 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact215 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact216 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact190 fact177 fact215 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact217 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic43 _ _ _ Shared03.fact67 fact216 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nontrivial TopologyByExample.RigidDendrite := by
  have h429 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h429
private theorem fact219 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h428 : Nonempty (ℕ → Bool) := condition170
  have _h430 : Nontrivial TopologyByExample.RigidDendrite := condition218
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 fact190 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact220 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact221 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact222 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
private theorem fact223 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact224 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact199 fact176 fact184 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact225 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic51 _ _ _ _ fact221 fact223 fact224 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact226 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h443 : Nonempty (ℕ → Bool) := condition170
  have _h444 : Nontrivial TopologyByExample.RigidDendrite := condition218
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact95 fact221 Shared03.fact100 fact190 fact225 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact228 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact229 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared03.fact44 fact199 fact184 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact230 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic37 _ _ _ fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact231 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic31 _ _ _ _ _ fact200 fact202 fact177 fact205 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
private theorem fact232 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact72 fact231 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact234 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact73 fact233 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact235 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic32 _ _ _ _ fact233 fact182 fact202 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact236 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact71 fact235 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact237 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic12 _ _ _ fact199 fact176 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic24 _ _ _ fact237 fact233 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact239 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact106 fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact240 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact40 fact179 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact241 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic53 _ _ _ Shared03.fact95 fact221 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition242 : Nonempty Bool := by
  have h479 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h479
  have h478 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h479
    exact (inferInstance))
  exact h478
private theorem fact243 : ¬(PreconnectedSpace (sp6)) :=
  have _h477 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h480 : Nonempty Bool := condition242
  propLogic37 _ _ _ Shared03.fact48 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h483 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h484 : Nonempty Bool := condition242
  propLogic37 _ _ _ Shared03.fact50 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact245 : LocallyConnectedSpace (sp6) :=
  propLogic36 _ _ _ fact180 Shared02.fact117 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact246 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic40 _ _ _ fact215 Shared03.fact47 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h493 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h494 : Nonempty Bool := condition242
  propLogic42 _ _ _ fact186 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h497 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h498 : Nonempty Bool := condition242
  propLogic42 _ _ _ fact191 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h501 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h502 : Nonempty Bool := condition242
  propLogic42 _ _ _ fact193 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h505 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h506 : Nonempty Bool := condition242
  propLogic42 _ _ _ fact195 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic4 _ _ _ fact182 fact224 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h511 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h512 : Nonempty Bool := condition242
  propLogic42 _ _ _ fact252 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact254 : ¬(DiscreteTopology (sp6)) :=
  have _h515 : Nonempty Bool := condition242
  propLogic39 _ _ fact185 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h518 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h519 : Nonempty Bool := condition242
  propLogic38 _ _ _ fact203 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact256 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h522 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h523 : Nonempty Bool := condition242
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ fact205 Shared02.fact102 Shared03.fact86 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact257 : ¬(ContractibleSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic41 _ _ _ Shared03.fact74 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact259 : CompactSpace (sp6) :=
  propLogic36 _ _ _ fact199 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact260 : LocallyCompactSpace (sp6) :=
  propLogic36 _ _ _ fact211 Shared03.fact80 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact261 : SigmaCompactSpace (sp6) :=
  propLogic36 _ _ _ fact200 Shared02.fact129 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  have _h537 : Nonempty TopologyByExample.RigidDendrite := condition171
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic43 _ _ _ fact262 Shared02.fact122 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic42 _ _ _ fact216 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact265 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact266 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem fact267 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ _ fact266 fact224 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact268 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h549 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h550 : Nonempty Bool := condition242
  propLogic148 _ _ _ _ _ _ _ _ _ _ _ _ fact190 fact267 Shared03.fact86 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h555 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h556 : Nonempty Bool := condition242
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ fact190 fact182 fact267 Shared03.fact86 Shared03.fact94 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h561 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h562 : Nonempty Bool := condition242
  propLogic41 _ _ _ Shared02.fact126 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact273 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h565 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h566 : Nonempty Bool := condition242
  propLogic150 _ _ _ _ _ fact199 fact184 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h569 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h570 : Nonempty Bool := condition242
  propLogic38 _ _ _ fact183 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact275 : RegularSpace (sp6) :=
  propLogic36 _ _ _ fact202 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact276 : T1Space (sp6) :=
  propLogic36 _ _ _ fact177 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact277 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic31 _ _ _ _ _ fact261 fact275 fact276 fact256 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact278 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic36 _ _ _ fact235 Shared02.fact105 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact280 : SecondCountableTopology (sp6) :=
  propLogic36 _ _ _ fact182 Shared03.fact56 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact281 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact282 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact283 : CompletelyNormalSpace (sp6) :=
  have _h590 : Nonempty Bool := condition242
  propLogic114 _ _ _ Shared03.fact38 fact282 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact284 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic8 _ _ _ _ fact280 fact283 fact279 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact285 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic36 _ _ _ fact179 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact286 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic36 _ _ _ fact221 Shared03.fact94 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact287 : ¬(PreconnectedSpace (sp9)) :=
  have _h598 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h599 : Nonempty ℕ := condition134
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h602 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h603 : Nonempty ℕ := condition134
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact289 : LocallyConnectedSpace (sp9) :=
  propLogic60 _ _ _ fact180 Shared03.fact270 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact291 : T1Space (sp9) :=
  propLogic60 _ _ _ fact177 Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact292 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ fact186 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic13 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact294 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ fact191 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact295 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic61 _ _ _ fact193 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic61 _ _ _ fact252 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact298 : ¬(DiscreteTopology (sp9)) :=
  propLogic61 _ _ _ fact185 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic61 _ _ _ fact203 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact300 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic60 _ _ _ fact205 Shared02.fact324 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact301 : ¬(ContractibleSpace (sp9)) :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact302 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact303 : ¬(CompactSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact238 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact304 : LocallyCompactSpace (sp9) :=
  propLogic60 _ _ _ fact211 Shared03.fact271 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact305 : SigmaCompactSpace (sp9) :=
  propLogic60 _ _ _ fact200 Shared03.fact281 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic63 _ _ _ Shared03.fact275 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact307 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic105 _ _ _ Shared02.fact328 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h644 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h645 : Nonempty ℕ := condition134
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ fact190 Shared03.fact266 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic3 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h650 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h651 : Nonempty ℕ := condition134
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ fact221 Shared03.fact279 fact190 Shared03.fact266 fact225 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact311 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact312 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic123 _ _ _ Shared01.fact204 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact313 : SecondCountableTopology (sp9) :=
  propLogic60 _ _ _ fact182 Shared03.fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact314 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic61 _ _ _ fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h662 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h657 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact313 fact314 h662
  exact h657
private theorem fact316 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic60 _ _ _ fact231 Shared02.fact315 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact317 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic60 _ _ _ fact233 Shared02.fact321 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact318 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic60 _ _ _ fact235 Shared03.fact246 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact319 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic60 _ _ _ fact238 Shared02.fact369 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic60 _ _ _ fact179 Shared03.fact241 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact321 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic60 _ _ _ fact221 Shared03.fact279 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact322 : ¬(PreconnectedSpace (sp7)) :=
  have _h676 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h677 : Nonempty Bool := condition242
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h680 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h681 : Nonempty Bool := condition242
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact324 : LocallyConnectedSpace (sp7) :=
  propLogic53 _ _ _ fact180 Shared02.fact117 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact326 : T1Space (sp7) :=
  propLogic53 _ _ _ fact177 Shared03.fact60 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact327 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic42 _ _ _ fact186 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic13 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact329 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic42 _ _ _ fact191 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact330 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic42 _ _ _ fact193 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact331 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic42 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact332 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic42 _ _ _ fact252 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact333 : ¬(DiscreteTopology (sp7)) :=
  propLogic42 _ _ _ fact185 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic42 _ _ _ fact203 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact335 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic53 _ _ _ fact205 Shared02.fact110 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact336 : ¬(ContractibleSpace (sp7)) :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact337 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact338 : CompactSpace (sp7) :=
  propLogic53 _ _ _ fact199 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact339 : LocallyCompactSpace (sp7) :=
  propLogic53 _ _ _ fact211 Shared03.fact80 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact340 : SigmaCompactSpace (sp7) :=
  propLogic53 _ _ _ fact200 Shared02.fact129 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact342 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic56 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h722 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h723 : Nonempty Bool := condition242
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ fact190 Shared03.fact86 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact344 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact345 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h728 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h729 : Nonempty Bool := condition242
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ fact221 Shared03.fact94 fact190 Shared03.fact86 fact225 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact346 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact347 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic41 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact348 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ fact199 Shared03.fact43 fact184 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact349 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic42 _ _ _ fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact350 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic53 _ _ _ fact231 Shared02.fact106 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact351 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic53 _ _ _ fact233 Shared02.fact107 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact352 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic53 _ _ _ fact235 Shared02.fact105 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact353 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic53 _ _ _ fact238 Shared02.fact135 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact354 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic53 _ _ _ fact179 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact355 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic53 _ _ _ fact221 Shared03.fact94 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact356 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact357 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact358 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic36 _ _ _ fact176 fact181 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic67 _ _ _ fact358 fact185 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact360 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact362 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem fact363 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic7 _ _ _ fact362 fact215 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact364 : ¬(PreconnectedSpace (sp8)) :=
  have _h766 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h767 : Nonempty Unit := condition62
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact365 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h770 : Nonempty TopologyByExample.RigidDendrite := condition171
  have _h771 : Nonempty Unit := condition62
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact366 : LocallyConnectedSpace (sp8) :=
  propLogic60 _ _ _ fact180 Shared02.fact152 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact367 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact368 : T1Space (sp8) :=
  propLogic60 _ _ _ fact177 Shared02.fact161 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact369 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact186 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic13 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact371 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact191 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact372 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic61 _ _ _ fact193 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic61 _ _ _ fact252 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact375 : ¬(DiscreteTopology (sp8)) :=
  propLogic61 _ _ _ fact185 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact376 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic61 _ _ _ fact203 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact377 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic60 _ _ _ fact205 Shared02.fact148 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact378 : ¬(ContractibleSpace (sp8)) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact379 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact380 : CompactSpace (sp8) :=
  propLogic60 _ _ _ fact199 Shared02.fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact381 : LocallyCompactSpace (sp8) :=
  propLogic60 _ _ _ fact211 Shared02.fact151 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact382 : SigmaCompactSpace (sp8) :=
  propLogic60 _ _ _ fact200 Shared02.fact160 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact383 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic63 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact384 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic105 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact385 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h812 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h813 : Nonempty Unit := condition62
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ fact190 Shared02.fact162 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact386 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic3 _ _ fact385 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact387 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h818 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h819 : Nonempty Unit := condition62
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ fact221 Shared02.fact159 fact190 Shared02.fact162 fact225 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact388 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact389 : TopologyByExample.RigidSpace (sp8) :=
  have _h824 : Nontrivial TopologyByExample.RigidDendrite := condition218
  have _h825 : Nonempty Unit := condition62
  propLogic280 _ _ _ _ _ _ _ _ _ _ _ fact190 Shared02.fact162 fact222 Shared02.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact390 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ fact199 Shared02.fact139 fact184 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact391 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic61 _ _ _ fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact392 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic60 _ _ _ fact231 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact393 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ fact233 Shared02.fact147 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact394 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic60 _ _ _ fact235 Shared02.fact144 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic60 _ _ _ fact238 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact396 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic60 _ _ _ fact179 Shared02.fact142 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact397 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic60 _ _ _ fact221 Shared02.fact159 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty unitInterval := by
  have h845 : Nonempty unitInterval := inferInstance
  exact h845
private theorem fact399 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h844 : Nonempty ℕ := condition134
  have _h846 : Nonempty unitInterval := condition398
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact400 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h849 : Nonempty ℕ := condition134
  have _h850 : Nonempty unitInterval := condition398
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact401 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact270 Shared02.fact468 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact402 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact403 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact259 Shared02.fact462 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact404 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact482 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact405 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic13 _ _ _ fact403 fact404 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact406 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact481 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact407 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact483 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact408 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact485 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact409 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact476 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact410 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact458 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact411 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic165 _ _ _ Shared02.fact474 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact412 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared02.fact324 Shared02.fact460 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact413 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact414 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact415 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared03.fact238 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact416 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact271 Shared02.fact467 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact417 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact281 Shared02.fact479 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact418 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic229 _ _ _ Shared03.fact275 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact419 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic281 _ _ _ Shared02.fact328 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact420 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h891 : Nonempty ℕ := condition134
  have _h892 : Nonempty unitInterval := condition398
  propLogic194 _ _ _ _ _ Shared03.fact266 Shared02.fact481 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact421 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact422 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic282 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact279 Shared02.fact478 Shared03.fact236 Shared02.fact464 Shared02.fact453 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact423 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact424 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic230 _ _ _ Shared01.fact204 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact425 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact426 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact254 Shared02.fact454 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact427 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared02.fact315 Shared02.fact457 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact428 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared02.fact321 Shared02.fact459 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact429 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact246 Shared02.fact455 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact430 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared02.fact369 Shared02.fact484 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact431 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact241 Shared02.fact447 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact432 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic271 _ _ _ Shared03.fact279 Shared02.fact478 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition433 : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h917 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h917
private theorem fact434 : ¬(PreconnectedSpace (sp2)) :=
  have _h918 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h919 : Nonempty unitInterval := condition398
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact435 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h922 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h923 : Nonempty unitInterval := condition398
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact436 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.embeddableInRealLine
private theorem fact437 : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_locallyCompact
private theorem fact438 : ¬(LocallyConnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic30 _ _ _ fact436 fact437 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact439 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic179 _ _ _ fact438 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact440 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact441 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.completelyMetrizable
private theorem fact442 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact443 : T2Space TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact444 : T1Space TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact445 : T1Space (sp2) :=
  propLogic256 _ _ _ fact444 Shared02.fact462 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact446 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_totallyDisconnected
private theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic50 _ _ _ fact436 fact446 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic179 _ _ _ fact447 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact449 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic13 _ _ _ fact445 fact448 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact450 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic179 _ _ _ fact446 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact451 : ¬(TotallySeparatedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact452 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic179 _ _ _ fact451 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact453 : T0Space TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact454 : ¬(ZeroDimensionalSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic30 _ _ _ fact453 fact451 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic179 _ _ _ fact454 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact456 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_hasIsolatedPoint
private theorem fact457 : ¬(Subsingleton TopologyByExample.PolishLineGap.Space) :=
  have _h960 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact458 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic283 _ _ _ fact456 fact457 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact459 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic179 _ _ _ fact458 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact460 : ¬(DiscreteTopology TopologyByExample.PolishLineGap.Space) :=
  propLogic3 _ _ fact438 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact461 : ¬(DiscreteTopology (sp2)) :=
  propLogic179 _ _ _ fact460 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact462 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic3 _ _ fact447 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact463 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic179 _ _ _ fact462 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact464 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact465 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic256 _ _ _ fact464 Shared02.fact460 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact466 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact467 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact468 : RegularSpace TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact469 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic9 _ _ _ fact468 fact437 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact470 : ¬(CompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic3 _ _ fact469 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact471 : ¬(CompactSpace (sp2)) :=
  propLogic179 _ _ _ fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact472 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic179 _ _ _ fact437 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact473 : SigmaCompactSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.sigmaCompact
private theorem fact474 : SigmaCompactSpace (sp2) :=
  propLogic256 _ _ _ fact473 Shared02.fact479 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact475 : BaireSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact476 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic254 _ _ _ _ _ fact443 fact475 fact473 fact457 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact477 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic179 _ _ _ fact476 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact478 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic182 _ _ _ fact456 Shared02.fact464 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact479 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h1001 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h1002 : Nonempty unitInterval := condition398
  propLogic152 _ _ _ fact438 Shared02.fact468 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact480 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact479 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact481 : SecondCountableTopology TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact482 : SecondCountableTopology (sp2) :=
  propLogic256 _ _ _ fact481 Shared02.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact483 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic255 _ _ _ Shared02.fact472 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact484 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic104 _ _ _ fact482 fact483 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact485 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact486 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic88 _ _ _ fact436 fact462 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact487 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic180 _ _ _ fact486 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact488 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact489 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic256 _ _ _ fact436 Shared02.fact454 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact490 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact491 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic256 _ _ _ fact490 Shared02.fact457 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact492 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact493 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic256 _ _ _ fact492 Shared02.fact459 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact494 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact495 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic256 _ _ _ fact494 Shared02.fact455 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact496 : ParacompactSpace TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact497 : NormalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic5 _ _ _ fact496 fact443 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact498 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic24 _ _ _ fact497 fact492 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact499 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic256 _ _ _ fact498 Shared02.fact484 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact500 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic256 _ _ _ fact441 Shared02.fact447 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact501 : TopologicalSpace.SeparableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact502 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic256 _ _ _ fact501 Shared02.fact478 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact503 : ¬(PreconnectedSpace (sp5)) :=
  have _h1049 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h1050 : Nonempty Unit := condition62
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact504 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1053 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h1054 : Nonempty Unit := condition62
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact505 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic179 _ _ _ fact438 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact506 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact507 : T1Space (sp5) :=
  propLogic256 _ _ _ fact444 Shared02.fact161 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact508 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic179 _ _ _ fact447 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact509 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic13 _ _ _ fact507 fact508 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact510 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic179 _ _ _ fact446 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact511 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic179 _ _ _ fact451 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic179 _ _ _ fact454 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact513 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic179 _ _ _ fact458 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact514 : ¬(DiscreteTopology (sp5)) :=
  propLogic179 _ _ _ fact460 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact515 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic179 _ _ _ fact462 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact516 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic256 _ _ _ fact464 Shared02.fact148 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact517 : ¬(ContractibleSpace (sp5)) :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact518 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic2 _ _ fact503 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact519 : ¬(CompactSpace (sp5)) :=
  propLogic179 _ _ _ fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact520 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic179 _ _ _ fact437 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact521 : SigmaCompactSpace (sp5) :=
  propLogic256 _ _ _ fact473 Shared02.fact160 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact522 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic255 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact523 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic284 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact524 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h1095 : Nonempty TopologyByExample.PolishLineGap.Space := condition433
  have _h1096 : Nonempty Unit := condition62
  propLogic152 _ _ _ fact438 Shared02.fact152 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact525 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact524 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact526 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic118 _ _ _ _ _ fact473 fact481 fact443 fact437 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact527 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic285 _ _ _ _ _ _ _ _ _ _ fact501 Shared02.fact159 fact456 Shared02.fact141 fact526 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact528 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact525 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact529 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic180 _ _ _ fact486 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact530 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact531 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic256 _ _ _ fact436 Shared02.fact138 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact532 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic256 _ _ _ fact490 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact533 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic256 _ _ _ fact492 Shared02.fact147 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact534 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic256 _ _ _ fact494 Shared02.fact144 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact535 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic256 _ _ _ fact498 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact536 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic256 _ _ _ fact441 Shared02.fact142 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact537 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic256 _ _ _ fact501 Shared02.fact159 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared00.fact333, Shared00.fact332, Shared00.fact352, fact0, fact1, Shared00.fact356, Shared00.fact360, Shared00.fact361, Shared00.fact363, Shared00.fact358, Shared00.fact346, Shared00.fact357, Shared00.fact347, Shared00.fact331, Shared00.fact349, Shared00.fact326, Shared00.fact351, Shared00.fact325, Shared00.fact353, fact3, fact4, fact5, Shared00.fact337, fact7, Shared00.fact323, fact8, Shared00.fact348, Shared00.fact345, Shared00.fact344, Shared00.fact340, Shared00.fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared00.fact333) (dec_true Shared00.fact332) (dec_true Shared00.fact352) (dec_false fact0) (dec_false fact1) (dec_false Shared00.fact356) (dec_false Shared00.fact360) (dec_false Shared00.fact361) (dec_false Shared00.fact363) (dec_false Shared00.fact358) (dec_false Shared00.fact346) (dec_false Shared00.fact357) (dec_false Shared00.fact347) (dec_true Shared00.fact331) (dec_false Shared00.fact349) (dec_false Shared00.fact326) (dec_false Shared00.fact351) (dec_false Shared00.fact325) (dec_false Shared00.fact353) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false Shared00.fact337) (dec_false fact7) (dec_true Shared00.fact323) (dec_false fact8) (dec_false Shared00.fact348) (dec_false Shared00.fact345) (dec_false Shared00.fact344) (dec_false Shared00.fact340) (dec_false Shared00.fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared00.fact327, Shared00.fact335⟩, realises49⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨fact10, fact12, fact13, fact20, fact21, fact24, fact18, fact25, fact28, fact31, fact32, fact19, fact17, fact11, fact9, fact16, fact35, fact36, fact37, fact39, fact42, fact43, fact48, fact50, fact26, fact52, fact51, fact56, fact55, fact59, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true fact10) (dec_true fact12) (dec_true fact13) (dec_false fact20) (dec_false fact21) (dec_false fact24) (dec_false fact18) (dec_false fact25) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact19) (dec_false fact17) (dec_true fact11) (dec_true fact9) (dec_true fact16) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact39) (dec_false fact42) (dec_false fact43) (dec_false fact48) (dec_false fact50) (dec_true fact26) (dec_false fact52) (dec_false fact51) (dec_false fact56) (dec_false fact55) (dec_false fact59) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨fact60, fact61⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨fact63, fact64, fact65, fact66, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact67, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_false fact66) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact67) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_true fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨fact95, fact96⟩, realises52⟩
-- 0000000000000000000100000000111: sum(discrete-rational-extension, real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(PreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact99, fact100, fact101, fact102, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact103, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact120, fact121, fact122, fact123, fact124, fact127, fact126, fact128, fact129, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  Core.mk_realises 1879572480 (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact103) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact127) (dec_false fact126) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879572480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteRationalExtension) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact132, fact133⟩, realises79⟩
-- 0000000000000000110100000000111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact136, fact137, fact138, fact139, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact140, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact163, fact162, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  Core.mk_realises 1879769088 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact140) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact163) (dec_false fact162) (dec_false fact164) (dec_true fact165) (dec_true fact166) (dec_true fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769088 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact168, fact169⟩, realises82⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact172, fact173, fact174, fact175, fact188, fact187, fact192, fact194, fact196, fact197, fact198, fact204, fact206, fact207, fact208, fact209, fact212, fact213, fact214, fact217, fact219, fact220, fact226, fact227, fact228, fact229, fact230, fact232, fact234, fact236, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact188) (dec_false fact187) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact204) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact232) (dec_true fact234) (dec_true fact236) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact240, fact241⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact263, fact264, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact277, fact278, fact279, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact263) (dec_false fact264) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact285, fact286⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact287, fact288, fact289, fact290, fact293, fact292, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact315, fact314, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact293) (dec_false fact292) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact315) (dec_false fact314) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact320, fact321⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact322, fact323, fact324, fact325, fact328, fact327, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact328) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact354, fact355⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨fact190, fact357, fact180, fact359, fact360, fact186, fact191, fact193, fact195, fact252, fact185, fact203, fact205, fact356, fact189, fact199, fact211, fact200, fact262, fact216, fact267, fact361, fact225, fact363, fact222, fact184, fact183, fact231, fact233, fact235, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true fact190) (dec_true fact357) (dec_true fact180) (dec_false fact359) (dec_false fact360) (dec_false fact186) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact252) (dec_false fact185) (dec_false fact203) (dec_true fact205) (dec_true fact356) (dec_true fact189) (dec_true fact199) (dec_true fact211) (dec_true fact200) (dec_false fact262) (dec_false fact216) (dec_false fact267) (dec_false fact361) (dec_false fact225) (dec_false fact363) (dec_true fact222) (dec_false fact184) (dec_false fact183) (dec_true fact231) (dec_true fact233) (dec_true fact235) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨fact179, fact221⟩, realises155⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact364, fact365, fact366, fact367, fact370, fact369, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact370) (dec_false fact369) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_true fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact396, fact397⟩, realises157⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact399, fact400, fact401, fact402, fact405, fact404, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact405) (dec_false fact404) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact431, fact432⟩, realises169⟩
-- 0000000000001000010000000011111: reciprocal-deletion-plus-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) := ⟨fact434, fact435, fact439, fact440, fact449, fact448, fact450, fact452, fact455, fact459, fact461, fact463, fact465, fact466, fact467, fact471, fact472, fact474, fact477, fact478, fact479, fact480, fact484, fact485, fact487, fact488, fact489, fact491, fact493, fact495, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  Core.mk_realises 2080509952 (dec_false fact434) (dec_false fact435) (dec_false fact439) (dec_false fact440) (dec_false fact449) (dec_false fact448) (dec_false fact450) (dec_false fact452) (dec_false fact455) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact471) (dec_false fact472) (dec_true fact474) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact484) (dec_false fact485) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_true fact491) (dec_true fact493) (dec_true fact495) (dec_true fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ unitInterval), inferInstance, ⟨fact500, fact502⟩, realises226⟩
-- 0000000000001000010100000011111: reciprocal-deletion-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) := ⟨fact503, fact504, fact505, fact506, fact509, fact508, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ Unit) = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  Core.mk_realises 2081034240 (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact509) (dec_false fact508) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_true fact532) (dec_true fact533) (dec_true fact534) (dec_true fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ Unit), inferInstance, ⟨fact536, fact537⟩, realises227⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
