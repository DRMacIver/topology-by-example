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
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp2 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp4 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp5 := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact1 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact2 : PreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact1 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact4 Shared02.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h10 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.RigidRealPower := by
  have h12 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h12
private theorem fact9 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h11 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic115 _ _ _ fact11 Shared02.fact333 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic53 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic37 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact16 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic37 _ _ _ fact1 fact21 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h48 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact25 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact26 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic71 _ _ _ fact26 fact16 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic82 _ _ _ fact27 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(DiscreteTopology (sp0)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic45 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact31 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ fact30 fact16 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic116 _ _ _ fact31 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact34 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact35 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic9 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic35 _ _ _ _ fact1 fact26 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact37 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ fact35 fact26 fact36 Shared02.fact352 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact39 : ContractibleSpace (sp0) :=
  propLogic81 _ _ _ fact38 Shared02.fact324 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic118 _ _ _ Shared02.fact331 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(CompactSpace (sp0)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic84 _ _ _ Shared02.fact319 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(LocallyCompactSpace (sp0)) :=
  have _h91 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ Shared02.fact345 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(SigmaCompactSpace (sp0)) :=
  have _h95 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic84 _ _ _ Shared02.fact318 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic58 _ _ _ _ _ fact25 fact35 fact44 fact38 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact45 Shared02.fact347 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic82 _ _ _ fact36 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h108 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h109 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic84 _ _ _ Shared02.fact354 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ fact48 fact46 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic29 _ _ _ fact33 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ _ fact52 Shared02.fact335 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic9 _ _ _ fact24 fact54 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ fact55 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact57 : BaireSpace (sp0) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic70 _ _ _ _ _ fact2 fact53 fact57 fact49 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h133 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h134 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic116 _ _ _ fact60 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h138 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h137 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic50 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h138
  exact h137
private theorem fact63 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h139 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h140 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ _ _ fact30 fact62 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h143 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h144 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic115 _ _ _ fact14 Shared02.fact348 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h147 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h148 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ Shared02.fact340 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h151 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h152 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ Shared02.fact339 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h155 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h156 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ Shared02.fact337 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h159 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h160 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ Shared02.fact336 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ fact69 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact71 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact263 Shared02.fact54 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact72 : PreconnectedSpace (sp1) :=
  propLogic40 _ _ _ fact71 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact262 Shared02.fact53 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact74 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic40 _ _ _ fact73 Shared02.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact75 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact261 Shared02.fact66 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact76 : LocallyConnectedSpace (sp1) :=
  propLogic40 _ _ _ fact75 Shared02.fact346 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty ℝ := by
  have h181 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h183 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h182 : Nonempty ℝ := condition78
  let : Nonempty ℝ := h182
  have h184 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h184
  have h180 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h180
private theorem fact81 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h185 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic138 _ _ _ fact81 Shared02.fact333 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h192 : Nonempty ℝ := condition78
  have _h193 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact69 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h195 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h196 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact84 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h200 : Nonempty ℝ := condition78
  have _h201 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact75 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact87 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h203 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h204 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact86 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact88 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h208 : Nonempty ℝ := condition78
  have _h209 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact76 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h211 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h212 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact88 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact90 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h216 : Nonempty ℝ := condition78
  have _h217 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact77 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h219 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h220 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact90 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h224 : Nonempty ℝ := condition78
  have _h225 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact72 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h227 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h228 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact92 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact94 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h232 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic65 _ _ Shared02.fact137 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact95 : ¬(DiscreteTopology (sp1)) :=
  have _h234 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic45 _ _ fact94 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h238 : Nonempty ℝ := condition78
  have _h239 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic140 _ _ _ Shared02.fact70 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h241 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h242 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic57 _ _ _ fact96 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact98 : TopologyByExample.KCSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact99 : TopologyByExample.WellFilteredSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact100 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  have _h250 : Nonempty ℝ := condition78
  have _h251 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic141 _ _ _ _ _ _ _ Shared02.fact314 Shared02.fact65 fact99 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact101 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared02.fact304 Shared02.fact60 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic139 _ _ _ Shared02.fact63 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h257 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h258 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic48 _ _ _ _ _ _ _ _ _ _ _ _ _ fact100 fact101 fact102 Shared02.fact352 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact104 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact105 : ContractibleSpace (sp1) :=
  propLogic59 _ _ _ fact104 Shared02.fact324 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic57 _ _ _ fact77 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h266 : Nonempty ℝ := condition78
  have _h267 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared02.fact51 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(CompactSpace (sp1)) :=
  have _h269 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h270 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ fact107 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(LocallyCompactSpace (sp1)) :=
  have _h273 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h274 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic46 _ _ _ Shared02.fact345 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact110 : ¬(SigmaCompactSpace (sp1)) :=
  have _h277 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h278 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic52 _ _ _ Shared02.fact318 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic142 _ _ _ Shared02.fact153 Shared02.fact68 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic56 _ _ _ fact111 Shared02.fact347 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic49 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact114 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h288 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h289 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic52 _ _ _ Shared02.fact354 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic119 _ _ _ fact114 fact112 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact117 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact240 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact118 : SecondCountableTopology (sp1) :=
  propLogic40 _ _ _ fact117 Shared02.fact335 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact232 Shared02.fact52 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic40 _ _ _ fact119 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact121 : BaireSpace (sp1) :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic70 _ _ _ _ _ fact72 fact118 fact121 fact115 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h310 : Nonempty ℝ := condition78
  have _h311 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic140 _ _ _ Shared02.fact71 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h313 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h314 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic57 _ _ _ fact124 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h318 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h319 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic138 _ _ _ fact84 Shared02.fact348 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h321 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h316 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact118 fact126 h321
  exact h316
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h323 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h324 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic57 _ _ _ fact128 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact130 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h327 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h328 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic46 _ _ _ Shared02.fact339 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h331 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h332 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic46 _ _ _ Shared02.fact337 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h335 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h336 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic46 _ _ _ Shared02.fact336 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact133 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact270 Shared02.fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic40 _ _ _ fact133 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty (ℕ → ℕ) := by
  have h343 : Nonempty (ℕ → ℕ) := inferInstance
  exact h343
private theorem fact136 : ¬(PreconnectedSpace (sp2)) :=
  have _h344 : Nonempty (ℕ → ℕ) := condition135
  have _h345 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact137 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h348 : Nonempty (ℕ → ℕ) := condition135
  have _h349 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact138 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact139 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact141 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic84 _ _ _ fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact142 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic84 _ _ _ fact84 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact144 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic84 _ _ _ fact86 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact145 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic84 _ _ _ fact88 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact146 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic84 _ _ _ fact90 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact147 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact148 : ¬(DiscreteTopology (sp2)) :=
  propLogic82 _ _ _ Shared00.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact149 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic84 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact150 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact151 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact152 : ¬(CompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact153 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact154 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic84 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact156 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic83 _ _ _ Shared00.fact45 fact102 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h388 : Nonempty (ℕ → ℕ) := condition135
  have _h389 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic124 _ _ _ Shared00.fact48 fact75 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact159 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared02.fact148 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic143 _ _ _ _ _ _ _ _ _ _ Shared00.fact19 fact133 Shared00.fact22 fact159 fact160 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact162 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact163 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic116 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact164 : SecondCountableTopology (sp2) :=
  propLogic81 _ _ _ Shared00.fact28 fact117 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact165 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact166 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic84 _ _ _ fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h406 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h401 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact164 fact166 h406
  exact h401
private theorem fact168 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic84 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact169 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic81 _ _ _ Shared00.fact36 fact169 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared02.fact130 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic81 _ _ _ Shared00.fact25 fact171 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact173 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared03.fact234 Shared02.fact46 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact174 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact175 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ _ fact117 fact175 fact171 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic81 _ _ _ Shared00.fact57 fact176 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact178 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic81 _ _ _ Shared00.fact6 fact119 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact179 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic81 _ _ _ Shared00.fact19 fact133 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact180 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic138 _ _ _ Shared03.fact252 Shared02.fact62 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact182 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic28 _ _ _ Shared02.fact167 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact184 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h440 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h439 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact117 fact165 h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty ℕ := by
  have h444 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h444
  have h443 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h444
    exact (inferInstance))
  exact h443
private theorem fact188 : ¬(PreconnectedSpace (sp5)) :=
  have _h442 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h445 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h448 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h449 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact190 : LocallyConnectedSpace (sp5) :=
  propLogic59 _ _ _ fact75 Shared03.fact158 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic49 _ _ _ fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact193 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact192 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact194 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic49 _ _ _ fact84 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact195 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic49 _ _ _ fact86 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic49 _ _ _ fact88 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic49 _ _ _ fact90 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic49 _ _ _ fact92 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact199 : ¬(DiscreteTopology (sp5)) :=
  propLogic49 _ _ _ fact94 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic49 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact201 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact202 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact203 : ¬(CompactSpace (sp5)) :=
  propLogic49 _ _ _ fact107 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact204 : LocallyCompactSpace (sp5) :=
  propLogic59 _ _ _ fact159 Shared03.fact159 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact205 : SigmaCompactSpace (sp5) :=
  propLogic59 _ _ _ fact182 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic49 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact207 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic62 _ _ _ Shared03.fact169 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h488 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h489 : Nonempty ℕ := condition187
  propLogic144 _ _ _ _ _ fact86 Shared03.fact184 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ _ _ _ _ _ _ _ fact133 Shared03.fact117 fact102 Shared03.fact80 fact160 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic57 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact213 : SecondCountableTopology (sp5) :=
  propLogic59 _ _ _ fact117 Shared03.fact121 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic49 _ _ _ fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h504 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h499 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact213 fact214 h504
  exact h499
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic49 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact217 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic59 _ _ _ fact169 Shared03.fact101 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact218 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic59 _ _ _ fact171 Shared03.fact94 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact219 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic59 _ _ _ fact176 Shared03.fact124 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic59 _ _ _ fact119 Shared03.fact130 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic59 _ _ _ fact133 Shared03.fact117 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty Circle := by
  have h518 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty (ℕ → Bool) := by
  have h520 : Nonempty (ℕ → Bool) := inferInstance
  exact h520
private theorem fact224 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h519 : Nonempty Circle := condition222
  have _h521 : Nonempty (ℕ → Bool) := condition223
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact225 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h524 : Nonempty Circle := condition222
  have _h525 : Nonempty (ℕ → Bool) := condition223
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact227 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared00.fact169 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact228 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic0 _ _ _ Shared01.fact337 fact227 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact229 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared00.fact168 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact230 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared00.fact170 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact231 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared00.fact172 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ Shared03.fact174 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact233 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ Shared03.fact140 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared00.fact162 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact235 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact236 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact237 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic81 _ _ _ Shared01.fact263 Shared03.fact135 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact238 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic84 _ _ _ Shared03.fact167 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition239 : Nontrivial Circle := by
  have h554 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h554
private theorem fact240 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h555 : Nontrivial Circle := condition239
  have _h556 : Nonempty (ℕ → Bool) := condition223
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact136 Shared03.fact181 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact241 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact243 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic118 _ _ _ Shared03.fact172 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact244 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ Shared01.fact263 Shared03.fact135 Shared01.fact315 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h568 : Nonempty Circle := condition222
  let : Nonempty Circle := h568
  have h567 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h567
private theorem fact246 : ¬(PreconnectedSpace (sp4)) :=
  have _h569 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h570 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact247 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h573 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h574 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact248 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic82 _ _ _ Shared01.fact327 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact249 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact250 : T1Space (sp4) :=
  propLogic81 _ _ _ Shared01.fact337 Shared03.fact110 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic82 _ _ _ fact227 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact252 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact253 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic82 _ _ _ fact229 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact254 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic82 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic82 _ _ _ fact231 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact256 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic82 _ _ _ fact232 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact257 : ¬(DiscreteTopology (sp4)) :=
  propLogic82 _ _ _ fact233 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact258 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic82 _ _ _ fact234 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact259 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic81 _ _ _ Shared01.fact311 Shared03.fact103 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact260 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact261 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact262 : ¬(CompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact99 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact263 : LocallyCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact324 Shared03.fact159 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact264 : SigmaCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact334 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact265 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact266 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic100 _ _ _ Shared03.fact169 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact267 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h615 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h616 : Nonempty ℕ := condition187
  propLogic124 _ _ _ Shared01.fact327 Shared03.fact158 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact269 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ _ Shared01.fact292 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact271 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ Shared02.fact35 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact272 : SecondCountableTopology (sp4) :=
  propLogic81 _ _ _ Shared01.fact328 Shared03.fact121 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact273 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic82 _ _ _ Shared01.fact306 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h631 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h626 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact272 fact273 h631
  exact h626
private theorem fact275 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact304 Shared03.fact96 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact276 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact308 Shared03.fact101 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact277 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact302 Shared03.fact94 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact278 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact344 Shared03.fact124 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact279 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact269 Shared03.fact130 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact280 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic81 _ _ _ Shared01.fact331 Shared03.fact117 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact281 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h645 : Nonempty Circle := condition222
  have _h646 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h649 : Nonempty Circle := condition222
  have _h650 : Nonempty ℕ := condition187
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact283 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared00.fact159 Shared03.fact158 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact284 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact285 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact336 Shared03.fact110 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact169 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic0 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact288 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact168 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact289 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact170 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact290 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact172 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact291 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact164 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact292 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared01.fact316 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact162 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact294 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact309 Shared03.fact103 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact295 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact296 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact297 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic84 _ _ _ Shared03.fact99 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact298 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact319 Shared03.fact159 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact299 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact332 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact301 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic100 _ _ _ Shared03.fact169 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h691 : Nontrivial Circle := condition239
  have _h692 : Nonempty ℕ := condition187
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact136 Shared03.fact184 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact304 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact270 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact306 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic116 _ _ _ Shared00.fact163 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact307 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact297 Shared03.fact121 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact308 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared01.fact305 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h707 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h702 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact307 fact308 h707
  exact h702
private theorem fact310 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact293 Shared03.fact96 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact311 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact294 Shared03.fact101 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact312 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact299 Shared03.fact94 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact313 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact340 Shared03.fact124 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact314 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact265 Shared03.fact130 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact315 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared01.fact296 Shared03.fact117 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty Bool := by
  have h723 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h723
  have h722 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h723
    exact (inferInstance))
  exact h722
private theorem fact317 : ¬(PreconnectedSpace (sp3)) :=
  have _h721 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h724 : Nonempty Bool := condition316
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h727 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h728 : Nonempty Bool := condition316
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact319 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic82 _ _ _ Shared01.fact327 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact321 : T1Space (sp3) :=
  propLogic81 _ _ _ Shared01.fact337 Shared03.fact74 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact322 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic82 _ _ _ fact227 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact321 fact322 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact324 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic82 _ _ _ fact229 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact325 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic82 _ _ _ fact230 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic82 _ _ _ fact231 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact327 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic82 _ _ _ fact232 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact328 : ¬(DiscreteTopology (sp3)) :=
  propLogic82 _ _ _ fact233 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact329 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic82 _ _ _ fact234 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact330 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic81 _ _ _ Shared01.fact311 Shared03.fact56 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact331 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact332 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact333 : CompactSpace (sp3) :=
  propLogic81 _ _ _ fact237 Shared03.fact42 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact334 : LocallyCompactSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact324 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact335 : SigmaCompactSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact334 Shared03.fact71 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact336 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic84 _ _ _ Shared03.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact337 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic100 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h769 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition245
  have _h770 : Nonempty Bool := condition316
  propLogic124 _ _ _ Shared01.fact327 Shared03.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact340 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ _ Shared01.fact292 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact342 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic118 _ _ _ Shared03.fact68 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact343 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ fact237 Shared03.fact42 fact244 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact344 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic82 _ _ _ Shared01.fact306 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact345 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact304 Shared03.fact53 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact346 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact308 Shared03.fact54 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact347 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact302 Shared03.fact52 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact348 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact344 Shared03.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact349 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact269 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact350 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic81 _ _ _ Shared01.fact331 Shared03.fact70 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact351 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h797 : Nonempty Circle := condition222
  have _h798 : Nonempty Bool := condition316
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h801 : Nonempty Circle := condition222
  have _h802 : Nonempty Bool := condition316
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact353 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared00.fact159 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact354 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact355 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact336 Shared03.fact74 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact169 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact357 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic0 _ _ _ fact355 fact356 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact358 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact168 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact359 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact170 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact360 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact172 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact164 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact362 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared01.fact316 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact363 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact162 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact364 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact309 Shared03.fact56 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact365 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact366 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact367 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact263 Shared03.fact42 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact368 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact319 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact369 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact332 Shared03.fact71 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact371 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic62 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h843 : Nontrivial Circle := condition239
  have _h844 : Nonempty Bool := condition316
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact136 Shared03.fact65 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact373 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact374 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic40 _ _ _ Shared01.fact270 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact375 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact376 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic57 _ _ _ Shared00.fact163 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact377 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic146 _ _ _ _ _ Shared01.fact263 Shared03.fact42 Shared01.fact315 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared01.fact305 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact379 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact293 Shared03.fact53 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact380 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact294 Shared03.fact54 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact381 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact299 Shared03.fact52 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact382 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact340 Shared03.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact383 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact265 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact384 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic59 _ _ _ Shared01.fact296 Shared03.fact70 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact385 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h871 : Nonempty Circle := condition222
  have _h872 : Nonempty ℕ := condition187
  propLogic84 _ _ _ Shared02.fact10 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact386 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h875 : Nonempty Circle := condition222
  have _h876 : Nonempty ℕ := condition187
  propLogic84 _ _ _ Shared02.fact11 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact387 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared00.fact159 Shared03.fact158 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact388 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic115 _ _ _ Shared00.fact152 Shared02.fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact389 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic5 _ _ fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact390 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h885 : Nonempty Circle := condition222
  have _h886 : Nonempty ℕ := condition187
  propLogic82 _ _ _ Shared00.fact169 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact391 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h889 : Nonempty Circle := condition222
  have _h890 : Nonempty ℕ := condition187
  propLogic82 _ _ _ Shared00.fact168 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact392 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h893 : Nonempty Circle := condition222
  have _h894 : Nonempty ℕ := condition187
  propLogic82 _ _ _ Shared00.fact170 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact393 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h897 : Nonempty Circle := condition222
  have _h898 : Nonempty ℕ := condition187
  propLogic82 _ _ _ Shared00.fact172 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact394 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h901 : Nonempty Circle := condition222
  have _h902 : Nonempty ℕ := condition187
  propLogic82 _ _ _ Shared00.fact164 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact395 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have _h905 : Nonempty ℕ := condition187
  propLogic45 _ _ Shared01.fact316 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact396 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h908 : Nonempty Circle := condition222
  have _h909 : Nonempty ℕ := condition187
  propLogic116 _ _ _ Shared00.fact162 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact397 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h912 : Nonempty Circle := condition222
  have _h913 : Nonempty ℕ := condition187
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact309 Shared03.fact86 Shared03.fact184 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact398 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic82 _ _ _ Shared00.fact137 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact399 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic116 _ _ _ Shared00.fact153 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact400 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h920 : Nonempty Circle := condition222
  have _h921 : Nonempty ℕ := condition187
  propLogic84 _ _ _ Shared03.fact99 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact401 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact319 Shared03.fact159 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact402 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact332 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact403 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic83 _ _ _ Shared00.fact161 Shared03.fact170 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact404 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic82 _ _ _ Shared01.fact317 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact405 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact314 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact406 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact313 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact407 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic148 _ _ _ _ _ Shared01.fact270 Shared03.fact80 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact408 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact312 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact409 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h940 : Nonempty Circle := condition222
  have _h941 : Nonempty ℕ := condition187
  propLogic116 _ _ _ Shared00.fact163 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact410 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h944 : Nonempty Circle := condition222
  have _h945 : Nonempty ℕ := condition187
  propLogic120 _ _ _ _ _ Shared01.fact263 Shared01.fact315 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact411 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h948 : Nonempty Circle := condition222
  have _h949 : Nonempty ℕ := condition187
  propLogic116 _ _ _ Shared01.fact305 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact412 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact298 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact413 : T1Space ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact336 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact414 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic43 _ _ _ _ _ fact402 fact412 fact413 fact397 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact415 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact416 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact299 Shared03.fact94 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact417 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact297 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact418 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have _h965 : Nonempty ℕ := condition187
  propLogic107 _ _ _ Shared03.fact80 Shared01.fact339 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact419 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic19 _ _ _ _ fact417 fact418 fact416 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact420 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact265 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact421 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic9 _ _ _ Shared01.fact296 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact422 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h973 : Nonempty Circle := condition222
  have _h974 : Nonempty Bool := condition316
  propLogic52 _ _ _ Shared03.fact46 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h977 : Nonempty Circle := condition222
  have _h978 : Nonempty Bool := condition316
  propLogic52 _ _ _ Shared03.fact47 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact424 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared00.fact159 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact425 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic138 _ _ _ Shared00.fact152 Shared03.fact45 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact426 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h987 : Nonempty Circle := condition222
  have _h988 : Nonempty Bool := condition316
  propLogic49 _ _ _ Shared00.fact169 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact428 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h991 : Nonempty Circle := condition222
  have _h992 : Nonempty Bool := condition316
  propLogic49 _ _ _ Shared00.fact168 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact429 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h995 : Nonempty Circle := condition222
  have _h996 : Nonempty Bool := condition316
  propLogic49 _ _ _ Shared00.fact170 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact430 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h999 : Nonempty Circle := condition222
  have _h1000 : Nonempty Bool := condition316
  propLogic49 _ _ _ Shared00.fact172 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact431 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h1003 : Nonempty Circle := condition222
  have _h1004 : Nonempty Bool := condition316
  propLogic49 _ _ _ Shared00.fact164 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact432 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have _h1007 : Nonempty Bool := condition316
  propLogic45 _ _ Shared01.fact316 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact433 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h1010 : Nonempty Circle := condition222
  have _h1011 : Nonempty Bool := condition316
  propLogic57 _ _ _ Shared00.fact162 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact434 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h1014 : Nonempty Circle := condition222
  have _h1015 : Nonempty Bool := condition316
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact309 Shared03.fact49 Shared03.fact65 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact435 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic49 _ _ _ Shared00.fact137 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact436 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic57 _ _ _ Shared00.fact153 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact437 : CompactSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact263 Shared03.fact42 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact438 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact319 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact439 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact332 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact440 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic56 _ _ _ Shared00.fact161 Shared03.fact64 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact441 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic49 _ _ _ Shared01.fact317 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact442 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact314 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact443 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact313 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact444 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic108 _ _ _ _ _ Shared01.fact270 Shared03.fact38 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact445 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact312 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact446 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h1040 : Nonempty Circle := condition222
  have _h1041 : Nonempty Bool := condition316
  propLogic57 _ _ _ Shared00.fact163 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact447 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h1044 : Nonempty Circle := condition222
  have _h1045 : Nonempty Bool := condition316
  propLogic150 _ _ _ _ _ Shared01.fact263 Shared01.fact315 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact448 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h1048 : Nonempty Circle := condition222
  have _h1049 : Nonempty Bool := condition316
  propLogic57 _ _ _ Shared01.fact305 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact449 : RegularSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact298 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact450 : T1Space ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact336 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact451 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic43 _ _ _ _ _ fact439 fact449 fact450 fact434 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact452 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact453 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact299 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact454 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact297 Shared03.fact69 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact455 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have _h1065 : Nonempty Bool := condition316
  propLogic107 _ _ _ Shared03.fact38 Shared01.fact339 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact456 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic19 _ _ _ _ fact454 fact455 fact453 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact457 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact265 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact458 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic40 _ _ _ Shared01.fact296 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact2, fact5, fact9, fact12, fact13, fact15, fact17, fact19, fact23, fact28, fact29, fact32, fact37, fact39, fact40, fact41, fact42, fact43, fact46, fact47, fact49, fact50, fact58, fact59, fact61, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact2) (dec_true fact5) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact23) (dec_false fact28) (dec_false fact29) (dec_false fact32) (dec_false fact37) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact56, fact70⟩, realises7⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact72, fact74, fact76, fact82, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact103, fact105, fact106, fact108, fact109, fact110, fact112, fact113, fact115, fact116, fact122, fact123, fact125, fact127, fact126, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact72) (dec_true fact74) (dec_true fact76) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact126) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact120, fact134⟩, realises8⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact136, fact137, fact138, fact139, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact141, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact161, fact162, fact163, fact167, fact166, fact168, fact170, fact172, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact141) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact167) (dec_false fact166) (dec_false fact168) (dec_true fact170) (dec_true fact172) (dec_true fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact178, fact179⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact71, fact73, fact75, fact180, fact181, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact140, fact104, fact77, fact107, fact159, fact182, fact111, fact102, fact183, fact184, fact160, fact185, fact124, fact186, fact165, fact128, fact169, fact171, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact71) (dec_true fact73) (dec_true fact75) (dec_false fact180) (dec_false fact181) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact140) (dec_true fact104) (dec_false fact77) (dec_false fact107) (dec_true fact159) (dec_true fact182) (dec_false fact111) (dec_false fact102) (dec_false fact183) (dec_false fact184) (dec_false fact160) (dec_false fact185) (dec_false fact124) (dec_false fact186) (dec_false fact165) (dec_false fact128) (dec_true fact169) (dec_true fact171) (dec_true fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact119, fact133⟩, realises76⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact188, fact189, fact190, fact191, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact192, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact192) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact220, fact221⟩, realises83⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact224, fact225, Shared01.fact327, fact226, fact228, fact227, fact229, fact230, fact231, fact232, fact233, fact234, Shared01.fact311, fact235, fact236, fact237, Shared01.fact324, Shared01.fact334, fact238, Shared01.fact318, fact240, fact241, Shared01.fact292, fact242, fact243, fact244, Shared01.fact306, Shared01.fact304, Shared01.fact308, Shared01.fact302, Shared01.fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact224) (dec_false fact225) (dec_false Shared01.fact327) (dec_false fact226) (dec_false fact228) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true Shared01.fact311) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_true Shared01.fact324) (dec_true Shared01.fact334) (dec_false fact238) (dec_false Shared01.fact318) (dec_false fact240) (dec_false fact241) (dec_true Shared01.fact292) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false Shared01.fact306) (dec_true Shared01.fact304) (dec_true Shared01.fact308) (dec_true Shared01.fact302) (dec_true Shared01.fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared01.fact269, Shared01.fact331⟩, realises144⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact246, fact247, fact248, fact249, fact252, fact251, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact274, fact273, fact275, fact276, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact252) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact274) (dec_false fact273) (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_true fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact279, fact280⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact281, fact282, fact283, fact284, fact287, fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact309, fact308, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact287) (dec_false fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact309) (dec_false fact308) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact314, fact315⟩, realises147⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact317, fact318, fact319, fact320, fact323, fact322, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact323) (dec_false fact322) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact349, fact350⟩, realises148⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact351, fact352, fact353, fact354, fact357, fact356, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact357) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact383, fact384⟩, realises149⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact414, fact415, fact416, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact414) (dec_true fact415) (dec_true fact416) (dec_true fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact420, fact421⟩, realises151⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact451, fact452, fact453, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact451) (dec_true fact452) (dec_true fact453) (dec_true fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact457, fact458⟩, realises152⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
