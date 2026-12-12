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
private noncomputable abbrev sp2 := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp3 := TopologyByExample.PolishLineGap.Space ⊕ unitInterval
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp5 := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev sp6 := TopologyByExample.PolishLineGap.Space ⊕ Unit
private noncomputable abbrev sp7 := (TopologyByExample.RigidDendrite) × (Bool)
private noncomputable abbrev sp8 := (TopologyByExample.RigidDendrite) ⊕ (Bool)
private noncomputable abbrev sp9 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp10 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic218 _ _ _ _ Shared02.fact261 Shared02.fact269 Shared02.fact281 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact1 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ Shared02.fact281 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact2 : T1Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ Shared02.fact276 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogic15 _ _ _ _ Shared02.fact267 fact2 Shared02.fact288 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ _ Shared02.fact257 Shared02.fact288 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogic257 _ _ _ Shared02.fact257 Shared02.fact288 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem fact7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ _ fact6 Shared02.fact288 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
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
  have h17 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidRealPower) Shared02.fact272 Shared02.fact282 h18
  exact h17
private theorem fact9 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem fact10 : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact11 : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem fact12 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact13 : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem fact14 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact15 : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact16 : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact19 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogic8 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic96 _ _ _ fact15 fact19 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact21 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition22 : Nonempty TopologyByExample.RigidHilbertCube := by
  have h35 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  exact h35
private theorem fact23 : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h36 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact24 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic16 _ _ _ fact12 fact23 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact25 : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact26 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem fact27 : T0Space TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact28 : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic16 _ _ _ fact27 fact25 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact29 : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact30 : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact31 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogic272 _ _ _ _ _ fact16 fact15 fact29 fact30 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact32 : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact33 : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact34 : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact35 : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic12 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact36 : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  have _h62 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic9 _ _ fact34 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact38 : T1Space TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogic15 _ _ _ _ fact10 fact38 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic6 _ _ _ fact41 fact30 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact44 : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact45 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact46 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogic10 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ _ fact26 fact23 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic96 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogic14 _ _ _ fact49 fact23 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact51 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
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
  have h90 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidHilbertCube) fact46 fact51 h93
  exact h90
private theorem fact53 : NormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic10 _ _ _ fact16 fact15 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact54 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem fact55 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic0 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact57 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact58 : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact59 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic19 _ _ _ _ fact46 fact58 fact54 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic12 _ _ _ fact14 fact34 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact61 : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty Unit := by
  have h111 : Nonempty Unit := inferInstance
  exact h111
private theorem fact63 : ¬(PreconnectedSpace (sp5)) :=
  have _h112 : Nonempty Unit := condition62
  have _h113 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact64 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h116 : Nonempty Unit := condition62
  have _h117 : Nonempty TopologyByExample.RigidHilbertCube := condition22
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact65 : LocallyConnectedSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact294 fact13 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact66 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact67 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic27 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic27 _ _ _ fact24 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact70 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic27 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic27 _ _ _ fact25 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ fact28 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact73 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic27 _ _ _ fact31 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact74 : ¬(DiscreteTopology (sp5)) :=
  propLogic27 _ _ _ fact32 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact75 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic27 _ _ _ fact19 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact76 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact78 : CompactSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact281 fact16 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact79 : LocallyCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact293 fact35 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact80 : SigmaCompactSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact302 fact36 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact81 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic36 _ _ _ Shared03.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact82 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic199 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nontrivial TopologyByExample.RigidHilbertCube := by
  have h157 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  exact h157
private theorem fact84 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h156 : Nonempty Unit := condition62
  have _h158 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact304 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact85 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h163 : Nonempty Unit := condition62
  have _h164 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact301 fact61 Shared03.fact304 fact10 fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact88 : TopologyByExample.RigidSpace (sp5) :=
  have _h169 : Nonempty Unit := condition62
  have _h170 : Nontrivial TopologyByExample.RigidHilbertCube := condition83
  propLogic258 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact304 fact10 Shared03.fact298 fact26 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact89 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared03.fact281 fact16 fact52 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact90 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic27 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact91 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic27 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact92 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ fact55 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact93 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ fact59 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact94 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ fact54 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact95 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact284 fact60 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact96 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic44 _ _ _ Shared03.fact301 fact61 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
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
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact100 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h195 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h196 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact101 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact67 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact104 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact248 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact253 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact107 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact254 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact256 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact74 («conditional_rule.sum-scattered» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : ¬(DiscreteTopology (sp0)) :=
  propLogic53 _ _ _ Shared00.fact64 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact111 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact249 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact112 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact113 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact114 : ¬(CompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact115 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact52 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact117 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact72 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact118 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic170 _ _ _ Shared00.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h236 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h236
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h235 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h237 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact79 Shared02.fact230 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h242 : Nonempty TopologyByExample.DiscreteRationalExtension := condition97
  have _h243 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact75 Shared02.fact233 Shared00.fact79 Shared02.fact230 Shared00.fact58 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic118 _ _ _ Shared00.fact73 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact125 : SecondCountableTopology (sp0) :=
  propLogic50 _ _ _ Shared00.fact61 Shared02.fact234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ Shared02.fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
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
  have h249 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact125 fact126 h254
  exact h249
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ Shared02.fact237 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact129 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact65 Shared02.fact231 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact130 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact60 Shared02.fact236 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact131 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact80 Shared02.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact132 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact57 Shared02.fact228 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact133 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact75 Shared02.fact233 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteRationalExtension)) (Y := (TopologyByExample.RealProjectivePlane)))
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
  propLogic116 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact137 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h276 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition135
  have _h277 : Nonempty TopologyByExample.RealProjectivePlane := condition98
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact138 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact396 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact139 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact248 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact143 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact253 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact144 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact254 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact256 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact146 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact251 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact147 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ Shared02.fact239 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact148 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact249 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact149 : ¬(ContractibleSpace (sp1)) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact151 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared00.fact363 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact152 : LocallyCompactSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact392 Shared02.fact243 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact153 : SigmaCompactSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact404 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact247 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact155 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic170 _ _ _ Shared00.fact381 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h316 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition135
  have _h317 : Nontrivial TopologyByExample.RealProjectivePlane := condition119
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact405 Shared02.fact230 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic205 _ _ _ _ _ _ _ Shared00.fact385 Shared02.fact234 Shared00.fact400 Shared00.fact375 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic119 _ _ _ Shared02.fact250 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact161 : SecondCountableTopology (sp1) :=
  propLogic50 _ _ _ Shared00.fact385 Shared02.fact234 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ Shared02.fact241 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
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
  have h327 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact161 fact162 h332
  exact h327
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact237 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact165 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact378 Shared02.fact231 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact371 Shared02.fact236 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact413 Shared02.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact369 Shared02.fact228 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic50 _ _ _ Shared00.fact402 Shared02.fact233 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact170 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared02.fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : T1Space (sp2) :=
  propLogic50 _ _ _ Shared01.fact174 fact170 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact172 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic170 _ _ _ Shared01.fact182 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : ¬(DiscreteTopology (sp2)) :=
  propLogic53 _ _ _ Shared01.fact169 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(Subsingleton (sp2)) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact175 : ¬(PreconnectedSpace (sp2)) :=
  propLogic238 _ _ _ _ fact171 fact172 fact174 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact176 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact177 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact187 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact248 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic0 _ _ _ fact171 fact178 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact180 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic47 _ _ _ Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact182 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact253 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact183 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact254 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact184 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact256 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact251 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact186 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact249 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact187 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact224 («conditional_rule.sum-aspherical» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact188 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (sp2)))
private theorem fact189 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact190 : CompactSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact146 Shared02.fact225 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact191 : LocallyCompactSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact185 Shared02.fact243 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact192 : SigmaCompactSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact196 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact193 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared01.fact181 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact194 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic239 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact182 Shared02.fact239 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact195 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic205 _ _ _ _ _ _ _ Shared01.fact193 Shared02.fact234 Shared01.fact180 Shared01.fact169 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact197 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact198 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic118 _ _ _ Shared01.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact199 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared01.fact146 Shared02.fact225 Shared02.fact238 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic47 _ _ _ Shared02.fact241 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact201 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact237 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact202 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact172 Shared02.fact231 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact203 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact163 Shared02.fact236 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact206 Shared02.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact152 Shared02.fact228 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact206 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic50 _ _ _ Shared01.fact195 Shared02.fact233 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty (ℕ → Bool) := by
  have h420 : Nonempty (ℕ → Bool) := inferInstance
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty TopologyByExample.RigidDendrite := by
  have h422 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h422
private theorem fact209 : ¬(PreconnectedSpace (sp4)) :=
  have _h421 : Nonempty (ℕ → Bool) := condition207
  have _h423 : Nonempty TopologyByExample.RigidDendrite := condition208
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact210 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h426 : Nonempty (ℕ → Bool) := condition207
  have _h427 : Nonempty TopologyByExample.RigidDendrite := condition208
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact211 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact212 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact213 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
private theorem fact214 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
private theorem fact215 : T1Space (sp4) :=
  propLogic44 _ _ _ Shared03.fact160 fact214 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact216 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
private theorem fact217 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
private theorem fact218 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic24 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact219 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h444 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h443 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact219 fact220 h444
  exact h443
private theorem fact222 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ _ fact218 fact222 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact224 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic27 _ _ _ fact223 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact215 fact224 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact226 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
private theorem fact227 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact228 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic18 _ _ _ fact227 fact222 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact229 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic27 _ _ _ fact228 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact230 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact231 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic27 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact232 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic26 _ _ _ _ fact219 fact214 fact220 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic27 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact234 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact235 : ¬(DiscreteTopology (sp4)) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact236 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
private theorem fact237 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact238 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact239 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
private theorem fact240 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic273 _ _ _ _ _ fact237 fact239 fact214 fact232 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic27 _ _ _ fact240 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact242 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
private theorem fact243 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic44 _ _ _ Shared03.fact123 fact242 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact244 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact245 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact246 : CompactSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact104 fact236 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact247 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact248 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic12 _ _ _ fact239 fact247 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact249 : LocallyCompactSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact132 fact248 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact250 : SigmaCompactSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact154 fact237 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact252 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact253 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ fact227 fact214 fact252 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic39 _ _ _ Shared03.fact127 fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition255 : Nontrivial TopologyByExample.RigidDendrite := by
  have h503 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h503
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h502 : Nonempty (ℕ → Bool) := condition207
  have _h504 : Nontrivial TopologyByExample.RigidDendrite := condition255
  propLogic246 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact162 fact227 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact258 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact259 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
private theorem fact260 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact261 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ fact236 fact213 fact221 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic102 _ _ _ _ fact258 fact260 fact261 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact263 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h517 : Nonempty (ℕ → Bool) := condition207
  have _h518 : Nontrivial TopologyByExample.RigidDendrite := condition255
  propLogic247 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact153 fact258 Shared03.fact162 fact227 fact262 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact265 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact266 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic248 _ _ _ _ _ Shared03.fact104 fact236 fact221 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact267 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic27 _ _ _ fact220 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact268 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic77 _ _ _ _ _ fact237 fact239 fact214 fact242 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
private theorem fact269 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact117 fact268 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact270 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact271 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact119 fact270 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact272 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic68 _ _ _ _ fact270 fact219 fact239 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact273 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact116 fact272 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact274 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic10 _ _ _ fact236 fact213 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic11 _ _ _ fact274 fact270 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
private theorem fact276 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact168 fact275 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact277 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact100 fact216 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact278 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact153 fact258 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition279 : Nonempty Bool := by
  have h553 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h553
  have h552 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h553
    exact (inferInstance))
  exact h552
private theorem fact280 : ¬(PreconnectedSpace (sp7)) :=
  have _h551 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h554 : Nonempty Bool := condition279
  propLogic27 _ _ _ Shared03.fact108 («conditional_rule.product-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h557 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h558 : Nonempty Bool := condition279
  propLogic27 _ _ _ Shared03.fact110 («conditional_rule.product-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact282 : LocallyConnectedSpace (sp7) :=
  propLogic29 _ _ _ fact217 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic136 _ _ _ fact252 Shared03.fact107 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact285 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h567 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h568 : Nonempty Bool := condition279
  propLogic36 _ _ _ fact223 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact286 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h571 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h572 : Nonempty Bool := condition279
  propLogic36 _ _ _ fact228 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact287 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h575 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h576 : Nonempty Bool := condition279
  propLogic36 _ _ _ fact230 («conditional_rule.product-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h579 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h580 : Nonempty Bool := condition279
  propLogic36 _ _ _ fact232 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact219 fact261 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact290 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h585 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h586 : Nonempty Bool := condition279
  propLogic36 _ _ _ fact289 («conditional_rule.product-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact291 : ¬(DiscreteTopology (sp7)) :=
  have _h589 : Nonempty Bool := condition279
  propLogic34 _ _ fact222 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h592 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h593 : Nonempty Bool := condition279
  propLogic31 _ _ _ fact240 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact293 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  have _h596 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h597 : Nonempty Bool := condition279
  propLogic84 _ _ _ _ _ _ _ _ _ _ _ _ _ fact242 Shared02.fact12 Shared03.fact140 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact294 : ¬(ContractibleSpace (sp7)) :=
  propLogic27 _ _ _ Shared03.fact111 («conditional_rule.product-contractible» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact295 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic35 _ _ _ Shared03.fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact296 : CompactSpace (sp7) :=
  propLogic29 _ _ _ fact236 Shared03.fact103 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact297 : LocallyCompactSpace (sp7) :=
  propLogic29 _ _ _ fact248 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact298 : SigmaCompactSpace (sp7) :=
  propLogic29 _ _ _ fact237 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact299 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite) :=
  have _h611 : Nonempty TopologyByExample.RigidDendrite := condition208
  propLogic9 _ _ fact247 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic39 _ _ _ fact299 Shared02.fact32 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic36 _ _ _ fact253 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact302 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
private theorem fact303 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ _ fact303 fact261 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact305 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h623 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h624 : Nonempty Bool := condition279
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ fact227 fact304 Shared03.fact140 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact306 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact307 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h629 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h630 : Nonempty Bool := condition279
  propLogic146 _ _ _ _ _ _ _ _ _ _ _ _ fact227 fact219 fact304 Shared03.fact140 Shared03.fact152 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact306 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact309 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h635 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h636 : Nonempty Bool := condition279
  propLogic35 _ _ _ Shared02.fact36 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact310 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h639 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h640 : Nonempty Bool := condition279
  propLogic147 _ _ _ _ _ fact236 fact221 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h643 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h644 : Nonempty Bool := condition279
  propLogic31 _ _ _ fact220 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact312 : RegularSpace (sp7) :=
  propLogic29 _ _ _ fact239 Shared03.fact144 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact313 : T1Space (sp7) :=
  propLogic29 _ _ _ fact214 Shared03.fact159 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact314 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic77 _ _ _ _ _ fact298 fact312 fact313 fact293 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact315 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact316 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic29 _ _ _ fact272 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact317 : SecondCountableTopology (sp7) :=
  propLogic29 _ _ _ fact219 Shared03.fact148 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact318 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact319 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact320 : CompletelyNormalSpace (sp7) :=
  have _h664 : Nonempty Bool := condition279
  propLogic81 _ _ _ Shared03.fact98 fact319 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact321 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic17 _ _ _ _ fact317 fact320 fact316 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic29 _ _ _ fact216 Shared03.fact99 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact323 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic29 _ _ _ fact258 Shared03.fact152 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact324 : ¬(PreconnectedSpace (sp10)) :=
  have _h672 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h673 : Nonempty ℕ := condition134
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact325 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h676 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h677 : Nonempty ℕ := condition134
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact326 : LocallyConnectedSpace (sp10) :=
  propLogic50 _ _ _ fact217 Shared03.fact388 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact327 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact328 : T1Space (sp10) :=
  propLogic50 _ _ _ fact214 Shared03.fact67 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic53 _ _ _ fact223 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact330 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic0 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact331 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic53 _ _ _ fact228 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact332 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic53 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic53 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact334 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic53 _ _ _ fact289 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact335 : ¬(DiscreteTopology (sp10)) :=
  propLogic53 _ _ _ fact222 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact336 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic53 _ _ _ fact240 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact337 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic50 _ _ _ fact242 Shared03.fact379 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact338 : ¬(ContractibleSpace (sp10)) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact339 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact340 : ¬(CompactSpace (sp10)) :=
  propLogic47 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact341 : LocallyCompactSpace (sp10) :=
  propLogic50 _ _ _ fact248 Shared03.fact389 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact342 : SigmaCompactSpace (sp10) :=
  propLogic50 _ _ _ fact237 Shared03.fact394 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic47 _ _ _ Shared01.fact326 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact344 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic55 _ _ _ Shared03.fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact345 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h718 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h719 : Nonempty ℕ := condition134
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ fact227 Shared03.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact346 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact347 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have _h724 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h725 : Nonempty ℕ := condition134
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact258 Shared03.fact90 fact227 Shared03.fact76 fact262 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic4 _ _ fact346 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact349 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic119 _ _ _ Shared01.fact191 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact350 : SecondCountableTopology (sp10) :=
  propLogic50 _ _ _ fact219 Shared03.fact61 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic53 _ _ _ fact220 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h736 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h731 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact350 fact351 h736
  exact h731
private theorem fact353 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic50 _ _ _ fact268 Shared03.fact372 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact354 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic50 _ _ _ fact270 Shared03.fact376 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact355 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic50 _ _ _ fact272 Shared03.fact370 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact356 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic50 _ _ _ fact275 Shared03.fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic50 _ _ _ fact216 Shared03.fact43 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact358 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic50 _ _ _ fact258 Shared03.fact90 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact359 : ¬(PreconnectedSpace (sp8)) :=
  have _h750 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h751 : Nonempty Bool := condition279
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact360 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h754 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h755 : Nonempty Bool := condition279
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact361 : LocallyConnectedSpace (sp8) :=
  propLogic44 _ _ _ fact217 Shared02.fact27 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact362 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact363 : T1Space (sp8) :=
  propLogic44 _ _ _ fact214 Shared03.fact159 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact223 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact365 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic0 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact366 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact228 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact367 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic36 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic36 _ _ _ fact289 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact370 : ¬(DiscreteTopology (sp8)) :=
  propLogic36 _ _ _ fact222 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact371 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic36 _ _ _ fact240 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact372 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic44 _ _ _ fact242 Shared02.fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact373 : ¬(ContractibleSpace (sp8)) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact374 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact375 : CompactSpace (sp8) :=
  propLogic44 _ _ _ fact236 Shared03.fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact376 : LocallyCompactSpace (sp8) :=
  propLogic44 _ _ _ fact248 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact377 : SigmaCompactSpace (sp8) :=
  propLogic44 _ _ _ fact237 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic27 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact379 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic46 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h796 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h797 : Nonempty Bool := condition279
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ fact227 Shared03.fact140 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact382 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h802 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h803 : Nonempty Bool := condition279
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ fact258 Shared03.fact152 fact227 Shared03.fact140 fact262 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact383 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact384 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic35 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact385 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ fact236 Shared03.fact103 fact221 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact386 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic36 _ _ _ fact220 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact387 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic44 _ _ _ fact268 Shared02.fact16 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact388 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact270 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact389 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact272 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact390 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic44 _ _ _ fact275 Shared02.fact45 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact391 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic44 _ _ _ fact216 Shared03.fact99 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact392 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic44 _ _ _ fact258 Shared03.fact152 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Bool)))
private theorem fact393 : ContractibleSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.contractibleSpace
private theorem fact394 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact395 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic29 _ _ _ fact213 fact218 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact396 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic94 _ _ _ fact395 fact222 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact397 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact398 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact399 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
private theorem fact400 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ _ fact399 fact252 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact401 : ¬(PreconnectedSpace (sp9)) :=
  have _h840 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h841 : Nonempty Unit := condition62
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact402 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h844 : Nonempty TopologyByExample.RigidDendrite := condition208
  have _h845 : Nonempty Unit := condition62
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact403 : LocallyConnectedSpace (sp9) :=
  propLogic50 _ _ _ fact217 Shared03.fact294 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact405 : T1Space (sp9) :=
  propLogic50 _ _ _ fact214 Shared03.fact303 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact406 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic53 _ _ _ fact223 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact407 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic0 _ _ _ fact405 fact406 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact408 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic53 _ _ _ fact228 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact409 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic53 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact410 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic53 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact411 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic53 _ _ _ fact289 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact412 : ¬(DiscreteTopology (sp9)) :=
  propLogic53 _ _ _ fact222 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact413 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic53 _ _ _ fact240 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact414 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic50 _ _ _ fact242 Shared03.fact290 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact415 : ¬(ContractibleSpace (sp9)) :=
  propLogic4 _ _ fact402 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact416 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact417 : CompactSpace (sp9) :=
  propLogic50 _ _ _ fact236 Shared03.fact281 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact418 : LocallyCompactSpace (sp9) :=
  propLogic50 _ _ _ fact248 Shared03.fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact419 : SigmaCompactSpace (sp9) :=
  propLogic50 _ _ _ fact237 Shared03.fact302 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact420 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic47 _ _ _ Shared03.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact421 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic55 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact422 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h886 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h887 : Nonempty Unit := condition62
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ fact227 Shared03.fact304 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact423 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact422 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact424 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h892 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h893 : Nonempty Unit := condition62
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact258 Shared03.fact301 fact227 Shared03.fact304 fact262 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact425 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact426 : TopologyByExample.RigidSpace (sp9) :=
  have _h898 : Nontrivial TopologyByExample.RigidDendrite := condition255
  have _h899 : Nonempty Unit := condition62
  propLogic274 _ _ _ _ _ _ _ _ _ _ _ fact227 Shared03.fact304 fact259 Shared03.fact298 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact427 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact236 Shared03.fact281 fact221 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact428 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic53 _ _ _ fact220 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact429 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic50 _ _ _ fact268 Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact430 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic50 _ _ _ fact270 Shared03.fact289 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact431 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic50 _ _ _ fact272 Shared03.fact286 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact432 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic50 _ _ _ fact275 Shared03.fact305 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact433 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic50 _ _ _ fact216 Shared03.fact284 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact434 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic50 _ _ _ fact258 Shared03.fact301 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty unitInterval := by
  have h919 : Nonempty unitInterval := inferInstance
  exact h919
private theorem fact436 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h918 : Nonempty ℕ := condition134
  have _h920 : Nonempty unitInterval := condition435
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact437 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h923 : Nonempty ℕ := condition134
  have _h924 : Nonempty unitInterval := condition435
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact438 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact388 Shared02.fact421 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact439 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact440 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact67 Shared02.fact411 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact439 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact442 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic0 _ _ _ fact440 fact441 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact443 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact434 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact444 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact445 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact448 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact446 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared01.fact468 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact447 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact438 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact448 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic162 _ _ _ Shared02.fact426 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact449 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact379 Shared02.fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact450 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact451 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact452 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic225 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact453 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact389 Shared02.fact419 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact454 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact394 Shared02.fact431 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact455 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic225 _ _ _ Shared01.fact326 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact456 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic275 _ _ _ Shared03.fact382 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact457 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h965 : Nonempty ℕ := condition134
  have _h966 : Nonempty unitInterval := condition435
  propLogic189 _ _ _ _ _ Shared03.fact76 Shared02.fact434 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact458 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic4 _ _ fact457 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact459 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic276 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact90 Shared02.fact429 Shared03.fact38 Shared02.fact414 Shared02.fact428 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact460 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact461 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic226 _ _ _ Shared01.fact191 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact462 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact463 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact60 Shared02.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact464 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact372 Shared02.fact401 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact465 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact376 Shared02.fact404 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact466 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact370 Shared02.fact399 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact467 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact399 Shared02.fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact468 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact43 Shared02.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact469 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic266 _ _ _ Shared03.fact90 Shared02.fact429 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h991 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h991
private theorem fact471 : ¬(PreconnectedSpace (sp3)) :=
  have _h992 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h993 : Nonempty unitInterval := condition435
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact472 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h996 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h997 : Nonempty unitInterval := condition435
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact473 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.embeddableInRealLine
private theorem fact474 : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_locallyCompact
private theorem fact475 : ¬(LocallyConnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic16 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact476 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic175 _ _ _ fact475 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact477 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact478 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.completelyMetrizable
private theorem fact479 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact480 : T2Space TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact481 : T1Space TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact482 : T1Space (sp3) :=
  propLogic252 _ _ _ fact481 Shared02.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact483 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_totallyDisconnected
private theorem fact484 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic18 _ _ _ fact473 fact483 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact485 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic175 _ _ _ fact484 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact486 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact482 fact485 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact487 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic175 _ _ _ fact483 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact488 : ¬(TotallySeparatedSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic3 _ _ fact483 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact489 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic175 _ _ _ fact488 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact490 : T0Space TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact481 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact491 : ¬(ZeroDimensionalSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic16 _ _ _ fact490 fact488 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic175 _ _ _ fact491 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact493 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) := TopologyByExample.PolishLineGap.not_hasIsolatedPoint
private theorem fact494 : ¬(Subsingleton TopologyByExample.PolishLineGap.Space) :=
  have _h1034 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact495 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic277 _ _ _ fact493 fact494 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact496 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic175 _ _ _ fact495 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact497 : ¬(DiscreteTopology TopologyByExample.PolishLineGap.Space) :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact498 : ¬(DiscreteTopology (sp3)) :=
  propLogic175 _ _ _ fact497 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact499 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact500 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic175 _ _ _ fact499 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact501 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact473 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact502 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic252 _ _ _ fact501 Shared02.fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact503 : ¬(ContractibleSpace (sp3)) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact504 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact471 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact505 : RegularSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact506 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic43 _ _ _ fact505 fact474 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact507 : ¬(CompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic4 _ _ fact506 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact508 : ¬(CompactSpace (sp3)) :=
  propLogic175 _ _ _ fact507 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact509 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic175 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact510 : SigmaCompactSpace TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.sigmaCompact
private theorem fact511 : SigmaCompactSpace (sp3) :=
  propLogic252 _ _ _ fact510 Shared02.fact431 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact512 : BaireSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact478 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact513 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic250 _ _ _ _ _ fact480 fact512 fact510 fact494 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact514 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic175 _ _ _ fact513 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact515 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic178 _ _ _ fact493 Shared02.fact414 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact516 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1075 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h1076 : Nonempty unitInterval := condition435
  propLogic149 _ _ _ fact475 Shared02.fact421 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact517 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact518 : SecondCountableTopology TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact473 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact519 : SecondCountableTopology (sp3) :=
  propLogic252 _ _ _ fact518 Shared02.fact443 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact520 : T2Space (sp3) :=
  propLogic252 _ _ _ fact480 Shared02.fact410 («conditional_rule.sum-t2» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact521 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic86 _ _ _ _ _ fact511 fact519 fact520 fact509 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact522 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact523 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic95 _ _ _ fact473 fact499 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.PolishLineGap.Space)) (h2 := h2))
private theorem fact524 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic176 _ _ _ fact523 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact525 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact526 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic252 _ _ _ fact473 Shared02.fact398 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact527 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact528 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic252 _ _ _ fact527 Shared02.fact401 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact529 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact530 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic252 _ _ _ fact529 Shared02.fact404 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact531 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact532 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic252 _ _ _ fact531 Shared02.fact399 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact533 : ParacompactSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact534 : NormalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic12 _ _ _ fact533 fact480 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact535 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishLineGap.Space :=
  propLogic11 _ _ _ fact534 fact529 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact536 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic252 _ _ _ fact535 Shared02.fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact537 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic252 _ _ _ fact478 Shared02.fact396 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact538 : TopologicalSpace.SeparableSpace TopologyByExample.PolishLineGap.Space :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact539 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic252 _ _ _ fact538 Shared02.fact429 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact540 : ¬(PreconnectedSpace (sp6)) :=
  have _h1123 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h1124 : Nonempty Unit := condition62
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact541 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h1127 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h1128 : Nonempty Unit := condition62
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact542 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic175 _ _ _ fact475 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact543 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact544 : T1Space (sp6) :=
  propLogic252 _ _ _ fact481 Shared03.fact303 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact545 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic175 _ _ _ fact484 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact546 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact544 fact545 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact547 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic175 _ _ _ fact483 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact548 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic175 _ _ _ fact488 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact549 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic175 _ _ _ fact491 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact550 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic175 _ _ _ fact495 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact551 : ¬(DiscreteTopology (sp6)) :=
  propLogic175 _ _ _ fact497 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact552 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic175 _ _ _ fact499 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact553 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic252 _ _ _ fact501 Shared03.fact290 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact554 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact541 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact555 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact556 : ¬(CompactSpace (sp6)) :=
  propLogic175 _ _ _ fact507 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact557 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic175 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact558 : SigmaCompactSpace (sp6) :=
  propLogic252 _ _ _ fact510 Shared03.fact302 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact559 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic251 _ _ _ Shared03.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact560 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic278 _ _ _ Shared03.fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact561 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1169 : Nonempty TopologyByExample.PolishLineGap.Space := condition470
  have _h1170 : Nonempty Unit := condition62
  propLogic149 _ _ _ fact475 Shared03.fact294 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact562 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact561 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact563 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolishLineGap.Space) :=
  propLogic86 _ _ _ _ _ fact510 fact518 fact480 fact474 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact564 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic279 _ _ _ _ _ _ _ _ _ _ fact538 Shared03.fact301 fact493 Shared03.fact283 fact563 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact565 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact566 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic176 _ _ _ fact523 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact567 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem fact568 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic252 _ _ _ fact473 Shared03.fact280 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact569 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic252 _ _ _ fact527 Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact570 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic252 _ _ _ fact529 Shared03.fact289 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact571 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic252 _ _ _ fact531 Shared03.fact286 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact572 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic252 _ _ _ fact535 Shared03.fact305 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact573 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic252 _ _ _ fact478 Shared03.fact284 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact574 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic252 _ _ _ fact538 Shared03.fact301 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared02.fact267, Shared02.fact266, Shared02.fact285, fact0, fact1, Shared02.fact289, Shared02.fact294, Shared02.fact295, Shared02.fact297, Shared02.fact292, Shared02.fact280, Shared02.fact290, Shared02.fact281, Shared02.fact265, Shared02.fact283, Shared02.fact260, Shared02.fact284, Shared02.fact259, Shared02.fact286, fact3, fact4, fact5, Shared02.fact271, fact7, Shared02.fact257, fact8, Shared02.fact282, Shared02.fact279, Shared02.fact278, Shared02.fact274, Shared02.fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared02.fact267) (dec_true Shared02.fact266) (dec_true Shared02.fact285) (dec_false fact0) (dec_false fact1) (dec_false Shared02.fact289) (dec_false Shared02.fact294) (dec_false Shared02.fact295) (dec_false Shared02.fact297) (dec_false Shared02.fact292) (dec_false Shared02.fact280) (dec_false Shared02.fact290) (dec_false Shared02.fact281) (dec_true Shared02.fact265) (dec_false Shared02.fact283) (dec_false Shared02.fact260) (dec_false Shared02.fact284) (dec_false Shared02.fact259) (dec_false Shared02.fact286) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false Shared02.fact271) (dec_false fact7) (dec_true Shared02.fact257) (dec_false fact8) (dec_false Shared02.fact282) (dec_false Shared02.fact279) (dec_false Shared02.fact278) (dec_false Shared02.fact274) (dec_false Shared02.fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared02.fact261, Shared02.fact269⟩, realises49⟩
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
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact175, fact176, fact177, fact179, fact181, fact178, fact182, fact183, fact184, fact185, fact173, fact186, fact180, fact188, fact189, fact190, fact191, fact192, fact193, fact172, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_false fact178) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact173) (dec_false fact186) (dec_false fact180) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_false fact193) (dec_true fact172) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact205, fact206⟩, realises84⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact209, fact210, fact211, fact212, fact225, fact224, fact229, fact231, fact233, fact234, fact235, fact241, fact243, fact244, fact245, fact246, fact249, fact250, fact251, fact254, fact256, fact257, fact263, fact264, fact265, fact266, fact267, fact269, fact271, fact273, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact225) (dec_false fact224) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact241) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact269) (dec_true fact271) (dec_true fact273) (dec_true fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact277, fact278⟩, realises117⟩
-- 0010000000001001110000000001111: product(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) × (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) × (Bool))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact300, fact301, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact314, fact315, fact316, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.RigidDendrite) × (Bool)) = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  Core.mk_realises 2013499396 (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_false fact300) (dec_false fact301) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_true fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) × (Bool)), inferInstance, ⟨fact322, fact323⟩, realises119⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact324, fact325, fact326, fact327, fact330, fact329, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact352, fact351, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact330) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact352) (dec_false fact351) (dec_true fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨fact357, fact358⟩, realises137⟩
-- 0010000000001001110100000001111: sum(rigid-dendrite, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Bool)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Bool))) := ⟨fact359, fact360, fact361, fact362, fact365, fact364, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Bool)) = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  Core.mk_realises 2014023684 (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact365) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_true fact389) (dec_true fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023684 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Bool)), inferInstance, ⟨fact391, fact392⟩, realises141⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨fact227, fact394, fact217, fact396, fact397, fact223, fact228, fact230, fact232, fact289, fact222, fact240, fact242, fact393, fact226, fact236, fact248, fact237, fact299, fact253, fact304, fact398, fact262, fact400, fact259, fact221, fact220, fact268, fact270, fact272, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true fact227) (dec_true fact394) (dec_true fact217) (dec_false fact396) (dec_false fact397) (dec_false fact223) (dec_false fact228) (dec_false fact230) (dec_false fact232) (dec_false fact289) (dec_false fact222) (dec_false fact240) (dec_true fact242) (dec_true fact393) (dec_true fact226) (dec_true fact236) (dec_true fact248) (dec_true fact237) (dec_false fact299) (dec_false fact253) (dec_false fact304) (dec_false fact398) (dec_false fact262) (dec_false fact400) (dec_true fact259) (dec_false fact221) (dec_false fact220) (dec_true fact268) (dec_true fact270) (dec_true fact272) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨fact216, fact258⟩, realises155⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact401, fact402, fact403, fact404, fact407, fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact407) (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact433, fact434⟩, realises157⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact436, fact437, fact438, fact439, fact442, fact441, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact442) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_true fact463) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact468, fact469⟩, realises169⟩
-- 0000000000001000010000000011111: reciprocal-deletion-plus-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) := ⟨fact471, fact472, fact476, fact477, fact486, fact485, fact487, fact489, fact492, fact496, fact498, fact500, fact502, fact503, fact504, fact508, fact509, fact511, fact514, fact515, fact516, fact517, fact521, fact522, fact524, fact525, fact526, fact528, fact530, fact532, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  Core.mk_realises 2080509952 (dec_false fact471) (dec_false fact472) (dec_false fact476) (dec_false fact477) (dec_false fact486) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact492) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact508) (dec_false fact509) (dec_true fact511) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact521) (dec_false fact522) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_true fact528) (dec_true fact530) (dec_true fact532) (dec_true fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ unitInterval), inferInstance, ⟨fact537, fact539⟩, realises226⟩
-- 0000000000001000010100000011111: reciprocal-deletion-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) := ⟨fact540, fact541, fact542, fact543, fact546, fact545, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ Unit) = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  Core.mk_realises 2081034240 (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact546) (dec_false fact545) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_true fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ Unit), inferInstance, ⟨fact573, fact574⟩, realises227⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
