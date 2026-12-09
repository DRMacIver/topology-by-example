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
  propLogic10 _ _ _ fact1 Shared00.fact338 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic10 _ _ _ fact4 Shared00.fact337 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic99 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic116 _ _ _ fact11 Shared00.fact346 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic30 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact16 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact1 fact21 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h48 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact25 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact26 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic54 _ _ _ fact26 fact16 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact27 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(DiscreteTopology (sp0)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic39 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact31 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic65 _ _ _ _ fact30 fact25 fact16 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic117 _ _ _ fact31 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact34 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact35 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic10 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic28 _ _ _ _ fact1 fact26 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact37 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ _ _ fact35 fact26 fact36 Shared00.fact367 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact39 : ContractibleSpace (sp0) :=
  propLogic98 _ _ _ fact38 Shared00.fact336 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic119 _ _ _ Shared00.fact344 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(CompactSpace (sp0)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic101 _ _ _ Shared00.fact332 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(LocallyCompactSpace (sp0)) :=
  have _h91 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ Shared00.fact360 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(SigmaCompactSpace (sp0)) :=
  have _h95 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic101 _ _ _ Shared00.fact331 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic53 _ _ _ _ _ fact25 fact35 fact44 fact38 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact45 Shared00.fact362 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic99 _ _ _ fact36 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : T2Space (sp0) :=
  propLogic10 _ _ _ fact25 Shared00.fact366 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic120 _ _ _ _ fact48 fact42 fact46 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic9 _ _ _ fact33 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : SecondCountableTopology (sp0) :=
  propLogic10 _ _ _ fact52 Shared00.fact342 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic10 _ _ _ fact24 fact54 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic10 _ _ _ fact55 Shared00.fact329 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact57 : BaireSpace (sp0) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic55 _ _ _ _ _ fact2 fact53 fact57 fact49 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h131 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h132 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic117 _ _ _ fact60 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h136 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h135 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h136
  exact h135
private theorem fact63 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h137 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h138 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic121 _ _ _ _ _ fact30 fact62 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h141 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h142 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic116 _ _ _ fact14 Shared00.fact363 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h145 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h146 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ Shared00.fact353 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h149 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h150 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ Shared00.fact352 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h153 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h154 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ Shared00.fact350 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h157 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h158 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ Shared00.fact349 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic10 _ _ _ fact69 Shared00.fact340 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact71 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact199 Shared00.fact117 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact72 : PreconnectedSpace (sp1) :=
  propLogic34 _ _ _ fact71 Shared00.fact338 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact198 Shared00.fact116 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact74 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic34 _ _ _ fact73 Shared00.fact337 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact75 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact207 Shared00.fact132 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact76 : LocallyConnectedSpace (sp1) :=
  propLogic34 _ _ _ fact75 Shared00.fact361 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact77 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty ℝ := by
  have h179 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h181 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h180 : Nonempty ℝ := condition78
  let : Nonempty ℝ := h180
  have h182 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h182
  have h178 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h178
private theorem fact81 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h183 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic138 _ _ _ fact81 Shared00.fact346 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h190 : Nonempty ℝ := condition78
  have _h191 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact134 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h193 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h194 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact84 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h198 : Nonempty ℝ := condition78
  have _h199 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact140 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact87 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h201 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h202 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact86 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact88 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h206 : Nonempty ℝ := condition78
  have _h207 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact141 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h209 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h210 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact88 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact90 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h214 : Nonempty ℝ := condition78
  have _h215 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact142 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h217 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h218 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact90 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h222 : Nonempty ℝ := condition78
  have _h223 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact137 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h225 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h226 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact92 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact94 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h230 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic60 _ _ Shared03.fact203 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact95 : ¬(DiscreteTopology (sp1)) :=
  have _h232 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic39 _ _ fact94 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h236 : Nonempty ℝ := condition78
  have _h237 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic140 _ _ _ Shared00.fact135 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h239 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h240 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic47 _ _ _ fact96 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact98 : TopologyByExample.KCSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared00.fact121 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact99 : TopologyByExample.WellFilteredSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact100 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  have _h248 : Nonempty ℝ := condition78
  have _h249 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic141 _ _ _ _ _ _ _ Shared03.fact238 Shared00.fact130 fact99 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact101 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact221 Shared00.fact122 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic139 _ _ _ Shared00.fact125 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h255 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h256 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ _ _ fact100 fact101 fact102 Shared00.fact367 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact104 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact105 : ContractibleSpace (sp1) :=
  propLogic56 _ _ _ fact104 Shared00.fact336 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic47 _ _ _ fact77 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h264 : Nonempty ℝ := condition78
  have _h265 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic139 _ _ _ Shared00.fact114 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(CompactSpace (sp1)) :=
  have _h267 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h268 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic40 _ _ _ fact107 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(LocallyCompactSpace (sp1)) :=
  have _h271 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h272 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ Shared00.fact360 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact110 : ¬(SigmaCompactSpace (sp1)) :=
  have _h275 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h276 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic33 _ _ _ Shared00.fact331 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic142 _ _ _ Shared03.fact209 Shared00.fact133 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic45 _ _ _ fact111 Shared00.fact362 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic40 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact114 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact220 Shared00.fact121 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact115 : T2Space (sp1) :=
  propLogic34 _ _ _ fact114 Shared00.fact366 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic120 _ _ _ _ fact115 fact109 fact112 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact118 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact229 Shared00.fact139 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact119 : SecondCountableTopology (sp1) :=
  propLogic34 _ _ _ fact118 Shared00.fact342 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact182 Shared00.fact115 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact121 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic34 _ _ _ fact120 Shared00.fact329 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact122 : BaireSpace (sp1) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ _ _ fact72 fact119 fact122 fact116 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h308 : Nonempty ℝ := condition78
  have _h309 : Nonempty (Set.Ico (0 : ℝ) 1) := condition79
  propLogic140 _ _ _ Shared00.fact136 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h311 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h312 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic47 _ _ _ fact125 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact127 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h316 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h317 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic138 _ _ _ fact84 Shared00.fact363 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h319 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h314 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact119 fact127 h319
  exact h314
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact130 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h321 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h322 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic47 _ _ _ fact129 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact131 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h325 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h326 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ Shared00.fact352 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact132 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h329 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h330 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ Shared00.fact350 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact133 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h333 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h334 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ Shared00.fact349 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact134 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact217 Shared00.fact138 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact135 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic34 _ _ _ fact134 Shared00.fact340 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty (ℕ → ℕ) := by
  have h341 : Nonempty (ℕ → ℕ) := inferInstance
  exact h341
private theorem fact137 : ¬(PreconnectedSpace (sp2)) :=
  have _h342 : Nonempty (ℕ → ℕ) := condition136
  have _h343 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact138 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h346 : Nonempty (ℕ → ℕ) := condition136
  have _h347 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact139 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic99 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact140 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact141 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact142 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic101 _ _ _ fact141 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact84 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact145 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact86 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact146 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ fact88 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic101 _ _ _ fact90 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact148 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic99 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact149 : ¬(DiscreteTopology (sp2)) :=
  propLogic99 _ _ _ Shared00.fact30 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact150 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic101 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact151 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact152 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact153 : ¬(CompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact154 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact155 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact156 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact157 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic100 _ _ _ Shared00.fact45 fact102 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact158 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h386 : Nonempty (ℕ → ℕ) := condition136
  have _h387 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  propLogic125 _ _ _ Shared00.fact48 fact75 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact160 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact241 Shared00.fact130 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact162 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic143 _ _ _ _ _ _ _ _ _ _ Shared00.fact19 fact134 Shared00.fact22 fact160 fact161 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact163 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact164 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic117 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact165 : SecondCountableTopology (sp2) :=
  propLogic98 _ _ _ Shared00.fact27 fact118 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact166 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact167 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic101 _ _ _ fact166 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h404 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h399 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact165 fact167 h404
  exact h399
private theorem fact169 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic101 _ _ _ fact129 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact171 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared00.fact35 fact170 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact186 Shared00.fact119 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact173 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared00.fact25 fact172 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact174 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact213 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact175 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact176 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ _ fact118 fact176 fact172 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact178 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared00.fact57 fact177 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact179 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic98 _ _ _ Shared00.fact6 fact120 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact180 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ Shared00.fact19 fact134 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact181 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic138 _ _ _ Shared03.fact202 Shared00.fact124 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact183 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared03.fact215 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h438 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h437 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact118 fact166 h438
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nonempty ℕ := by
  have h442 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h442
  have h441 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h442
    exact (inferInstance))
  exact h441
private theorem fact189 : ¬(PreconnectedSpace (sp5)) :=
  have _h440 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h443 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact190 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h446 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h447 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact191 : LocallyConnectedSpace (sp5) :=
  propLogic56 _ _ _ fact75 Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact192 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic40 _ _ _ fact141 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic40 _ _ _ fact84 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic40 _ _ _ fact86 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic40 _ _ _ fact88 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ fact90 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic40 _ _ _ fact92 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact200 : ¬(DiscreteTopology (sp5)) :=
  propLogic40 _ _ _ fact94 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic40 _ _ _ fact96 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact202 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact204 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ _ fact107 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact205 : LocallyCompactSpace (sp5) :=
  propLogic56 _ _ _ fact160 Shared02.fact98 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact206 : SigmaCompactSpace (sp5) :=
  propLogic56 _ _ _ fact183 Shared02.fact108 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic40 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact208 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic57 _ _ _ Shared02.fact92 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h486 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition80
  have _h487 : Nonempty ℕ := condition188
  propLogic144 _ _ _ _ _ fact86 Shared02.fact103 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic114 _ _ _ _ _ _ _ _ _ _ fact134 Shared02.fact82 fact102 Shared02.fact68 fact161 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic47 _ _ _ fact125 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact214 : SecondCountableTopology (sp5) :=
  propLogic56 _ _ _ fact118 Shared02.fact107 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact215 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic40 _ _ _ fact166 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h502 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h497 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact214 fact215 h502
  exact h497
private theorem fact217 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic40 _ _ _ fact129 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact218 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ fact170 Shared02.fact88 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact219 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic56 _ _ _ fact172 Shared02.fact86 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact220 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ fact177 Shared02.fact112 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact221 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic56 _ _ _ fact120 Shared02.fact74 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact222 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic56 _ _ _ fact134 Shared02.fact82 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty Circle := by
  have h516 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nonempty (ℕ → Bool) := by
  have h518 : Nonempty (ℕ → Bool) := inferInstance
  exact h518
private theorem fact225 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h517 : Nonempty Circle := condition223
  have _h519 : Nonempty (ℕ → Bool) := condition224
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h522 : Nonempty Circle := condition223
  have _h523 : Nonempty (ℕ → Bool) := condition224
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact227 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared00.fact103 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact229 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic0 _ _ _ Shared02.fact368 fact228 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact230 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared00.fact102 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact231 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared00.fact104 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact232 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared00.fact106 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact233 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic101 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact234 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic101 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact235 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared00.fact98 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact236 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact237 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact238 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic98 _ _ _ Shared02.fact331 Shared02.fact8 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact239 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic101 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nontrivial Circle := by
  have h552 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h552
private theorem fact241 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h553 : Nontrivial Circle := condition240
  have _h554 : Nonempty (ℕ → Bool) := condition224
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact68 Shared02.fact61 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact242 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact244 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic119 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact245 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ Shared02.fact331 Shared02.fact8 Shared00.fact92 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h566 : Nonempty Circle := condition223
  let : Nonempty Circle := h566
  have h565 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h565
private theorem fact247 : ¬(PreconnectedSpace (sp4)) :=
  have _h567 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h568 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact248 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h571 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h572 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact249 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact363 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact250 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact251 : T1Space (sp4) :=
  propLogic98 _ _ _ Shared02.fact368 Shared02.fact110 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact252 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic99 _ _ _ fact228 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact251 fact252 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact254 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic99 _ _ _ fact230 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic99 _ _ _ fact231 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic99 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic99 _ _ _ fact233 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact258 : ¬(DiscreteTopology (sp4)) :=
  propLogic99 _ _ _ fact234 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic99 _ _ _ fact235 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact260 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic98 _ _ _ Shared02.fact353 Shared02.fact90 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact261 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact262 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact247 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact263 : ¬(CompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared02.fact73 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact264 : LocallyCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact362 Shared02.fact98 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact265 : SigmaCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact367 Shared02.fact108 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared02.fact99 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact267 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic102 _ _ _ Shared02.fact92 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h613 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h614 : Nonempty ℕ := condition188
  propLogic125 _ _ _ Shared02.fact363 Shared02.fact97 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact270 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic10 _ _ _ Shared02.fact336 Shared02.fact84 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact271 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic119 _ _ _ Shared02.fact106 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact273 : SecondCountableTopology (sp4) :=
  propLogic98 _ _ _ Shared02.fact364 Shared02.fact107 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic99 _ _ _ Shared02.fact351 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h629 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h624 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact273 fact274 h629
  exact h624
private theorem fact276 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact349 Shared02.fact87 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact352 Shared02.fact88 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact348 Shared02.fact86 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact372 Shared02.fact112 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact334 Shared02.fact74 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact281 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact366 Shared02.fact82 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact282 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h643 : Nonempty Circle := condition223
  have _h644 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h647 : Nonempty Circle := condition223
  have _h648 : Nonempty ℕ := condition188
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact284 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared00.fact96 Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact286 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact340 Shared02.fact110 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact103 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic0 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact289 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact102 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact290 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact104 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact291 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact106 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact292 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact100 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact293 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared02.fact358 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact98 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact295 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact341 Shared02.fact90 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact296 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact297 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic5 _ _ fact282 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact298 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic101 _ _ _ Shared02.fact73 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact299 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact361 Shared02.fact98 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact300 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact337 Shared02.fact108 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact302 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared02.fact92 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h689 : Nontrivial Circle := condition240
  have _h690 : Nonempty ℕ := condition188
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact68 Shared02.fact103 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact304 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact305 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact335 Shared02.fact84 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact307 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic117 _ _ _ Shared00.fact99 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact308 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact346 Shared02.fact107 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact309 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared02.fact350 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h705 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h700 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact308 fact309 h705
  exact h700
private theorem fact311 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact342 Shared02.fact87 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact312 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact343 Shared02.fact88 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact313 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact347 Shared02.fact86 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact371 Shared02.fact112 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact333 Shared02.fact74 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact316 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact365 Shared02.fact82 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition317 : Nonempty Bool := by
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  exact h720
private theorem fact318 : ¬(PreconnectedSpace (sp3)) :=
  have _h719 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h722 : Nonempty Bool := condition317
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact319 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h725 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h726 : Nonempty Bool := condition317
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact320 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact363 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact322 : T1Space (sp3) :=
  propLogic98 _ _ _ Shared02.fact368 Shared03.fact107 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ fact228 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact324 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact325 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ fact230 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact326 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic99 _ _ _ fact231 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic99 _ _ _ fact232 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ fact233 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact329 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ fact234 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic99 _ _ _ fact235 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact331 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic98 _ _ _ Shared02.fact353 Shared03.fact89 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact332 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact333 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact318 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact334 : CompactSpace (sp3) :=
  propLogic98 _ _ _ fact238 Shared03.fact74 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact335 : LocallyCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact362 Shared03.fact95 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact336 : SigmaCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact367 Shared03.fact104 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact338 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic102 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact339 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h767 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition246
  have _h768 : Nonempty Bool := condition317
  propLogic125 _ _ _ Shared02.fact363 Shared03.fact96 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact340 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact341 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic10 _ _ _ Shared02.fact336 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact343 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic119 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact344 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ fact238 Shared03.fact74 fact245 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact345 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic99 _ _ _ Shared02.fact351 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact346 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact349 Shared03.fact86 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact347 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact352 Shared03.fact87 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact348 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact348 Shared03.fact85 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact372 Shared03.fact110 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact334 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact351 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact366 Shared03.fact103 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact352 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h795 : Nonempty Circle := condition223
  have _h796 : Nonempty Bool := condition317
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h799 : Nonempty Circle := condition223
  have _h800 : Nonempty Bool := condition317
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact354 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared00.fact96 Shared03.fact96 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact355 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact356 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact340 Shared03.fact107 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact357 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact103 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact358 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic0 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact359 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact102 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact360 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact104 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact361 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact106 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact100 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact363 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact358 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact98 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact365 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact341 Shared03.fact89 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact366 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact367 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic5 _ _ fact352 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact368 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact331 Shared03.fact74 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact369 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact361 Shared03.fact95 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact370 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact337 Shared03.fact104 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact371 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared00.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact372 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic57 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact373 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h841 : Nontrivial Circle := condition240
  have _h842 : Nonempty Bool := condition317
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact68 Shared03.fact98 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact374 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact375 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic34 _ _ _ Shared02.fact335 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact376 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact377 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic47 _ _ _ Shared00.fact99 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact378 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic146 _ _ _ _ _ Shared02.fact331 Shared03.fact74 Shared00.fact92 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact379 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact350 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact380 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact342 Shared03.fact86 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact381 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact343 Shared03.fact87 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact382 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact347 Shared03.fact85 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact371 Shared03.fact110 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact333 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact385 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact365 Shared03.fact103 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact386 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h869 : Nonempty Circle := condition223
  have _h870 : Nonempty ℕ := condition188
  propLogic101 _ _ _ Shared02.fact79 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h873 : Nonempty Circle := condition223
  have _h874 : Nonempty ℕ := condition188
  propLogic101 _ _ _ Shared02.fact80 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact388 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared00.fact96 Shared02.fact97 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic116 _ _ _ Shared00.fact88 Shared02.fact78 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact390 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h883 : Nonempty Circle := condition223
  have _h884 : Nonempty ℕ := condition188
  propLogic99 _ _ _ Shared00.fact103 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact392 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h887 : Nonempty Circle := condition223
  have _h888 : Nonempty ℕ := condition188
  propLogic99 _ _ _ Shared00.fact102 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact393 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h891 : Nonempty Circle := condition223
  have _h892 : Nonempty ℕ := condition188
  propLogic99 _ _ _ Shared00.fact104 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact394 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h895 : Nonempty Circle := condition223
  have _h896 : Nonempty ℕ := condition188
  propLogic99 _ _ _ Shared00.fact106 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact395 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h899 : Nonempty Circle := condition223
  have _h900 : Nonempty ℕ := condition188
  propLogic99 _ _ _ Shared00.fact100 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact396 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have _h903 : Nonempty ℕ := condition188
  propLogic39 _ _ Shared02.fact358 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact397 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h906 : Nonempty Circle := condition223
  have _h907 : Nonempty ℕ := condition188
  propLogic117 _ _ _ Shared00.fact98 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact398 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h910 : Nonempty Circle := condition223
  have _h911 : Nonempty ℕ := condition188
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact341 Shared02.fact75 Shared02.fact103 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact399 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic99 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic117 _ _ _ Shared00.fact89 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact401 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h918 : Nonempty Circle := condition223
  have _h919 : Nonempty ℕ := condition188
  propLogic101 _ _ _ Shared02.fact73 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact402 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact361 Shared02.fact98 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact403 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact337 Shared02.fact108 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic100 _ _ _ Shared00.fact97 Shared02.fact99 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic99 _ _ _ Shared02.fact359 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact406 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact356 Shared02.fact95 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact407 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact355 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact408 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic148 _ _ _ _ _ Shared02.fact335 Shared02.fact68 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact409 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact354 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h938 : Nonempty Circle := condition223
  have _h939 : Nonempty ℕ := condition188
  propLogic117 _ _ _ Shared00.fact99 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact411 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h942 : Nonempty Circle := condition223
  have _h943 : Nonempty ℕ := condition188
  propLogic121 _ _ _ _ _ Shared02.fact331 Shared00.fact92 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact412 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h946 : Nonempty Circle := condition223
  have _h947 : Nonempty ℕ := condition188
  propLogic117 _ _ _ Shared02.fact350 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact413 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact338 Shared02.fact105 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact414 : T1Space ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact340 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact415 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic21 _ _ _ _ _ fact403 fact413 fact414 fact398 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact416 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact417 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact347 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact418 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact346 Shared02.fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact419 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have _h963 : Nonempty ℕ := condition188
  propLogic35 _ _ _ Shared02.fact68 Shared02.fact370 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact420 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic20 _ _ _ _ fact418 fact419 fact417 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact421 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact333 Shared02.fact74 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact422 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic10 _ _ _ Shared02.fact365 Shared02.fact82 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact423 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h971 : Nonempty Circle := condition223
  have _h972 : Nonempty Bool := condition317
  propLogic33 _ _ _ Shared03.fact79 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact424 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h975 : Nonempty Circle := condition223
  have _h976 : Nonempty Bool := condition317
  propLogic33 _ _ _ Shared03.fact80 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact425 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared00.fact96 Shared03.fact96 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact426 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic138 _ _ _ Shared00.fact88 Shared03.fact78 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact427 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic5 _ _ fact426 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact428 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h985 : Nonempty Circle := condition223
  have _h986 : Nonempty Bool := condition317
  propLogic40 _ _ _ Shared00.fact103 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact429 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h989 : Nonempty Circle := condition223
  have _h990 : Nonempty Bool := condition317
  propLogic40 _ _ _ Shared00.fact102 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact430 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h993 : Nonempty Circle := condition223
  have _h994 : Nonempty Bool := condition317
  propLogic40 _ _ _ Shared00.fact104 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact431 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h997 : Nonempty Circle := condition223
  have _h998 : Nonempty Bool := condition317
  propLogic40 _ _ _ Shared00.fact106 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact432 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h1001 : Nonempty Circle := condition223
  have _h1002 : Nonempty Bool := condition317
  propLogic40 _ _ _ Shared00.fact100 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact433 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have _h1005 : Nonempty Bool := condition317
  propLogic39 _ _ Shared02.fact358 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact434 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h1008 : Nonempty Circle := condition223
  have _h1009 : Nonempty Bool := condition317
  propLogic47 _ _ _ Shared00.fact98 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact435 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h1012 : Nonempty Circle := condition223
  have _h1013 : Nonempty Bool := condition317
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact341 Shared03.fact82 Shared03.fact98 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact436 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic40 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact437 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic47 _ _ _ Shared00.fact89 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact438 : CompactSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact331 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact439 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact361 Shared03.fact95 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact440 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact337 Shared03.fact104 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact441 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic45 _ _ _ Shared00.fact97 Shared03.fact97 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact442 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic40 _ _ _ Shared02.fact359 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact443 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact356 Shared03.fact93 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact444 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact355 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact445 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic37 _ _ _ _ _ Shared02.fact335 Shared03.fact70 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact446 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact354 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact447 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h1038 : Nonempty Circle := condition223
  have _h1039 : Nonempty Bool := condition317
  propLogic47 _ _ _ Shared00.fact99 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact448 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h1042 : Nonempty Circle := condition223
  have _h1043 : Nonempty Bool := condition317
  propLogic150 _ _ _ _ _ Shared02.fact331 Shared00.fact92 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact449 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h1046 : Nonempty Circle := condition223
  have _h1047 : Nonempty Bool := condition317
  propLogic47 _ _ _ Shared02.fact350 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact450 : RegularSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact338 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact451 : T1Space ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact340 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact452 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic21 _ _ _ _ _ fact440 fact450 fact451 fact435 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact453 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact454 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact347 Shared03.fact85 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact455 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact346 Shared03.fact102 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact456 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have _h1063 : Nonempty Bool := condition317
  propLogic35 _ _ _ Shared03.fact70 Shared02.fact370 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact457 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic20 _ _ _ _ fact455 fact456 fact454 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact458 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact333 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact459 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic34 _ _ _ Shared02.fact365 Shared03.fact103 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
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
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact72, fact74, fact76, fact82, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact103, fact105, fact106, fact108, fact109, fact110, fact112, fact113, fact116, fact117, fact123, fact124, fact126, fact128, fact127, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact72) (dec_true fact74) (dec_true fact76) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact116) (dec_false fact117) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact127) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact121, fact135⟩, realises8⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact137, fact138, fact139, fact140, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact142, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact162, fact163, fact164, fact168, fact167, fact169, fact171, fact173, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact142) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact168) (dec_false fact167) (dec_false fact169) (dec_true fact171) (dec_true fact173) (dec_true fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact179, fact180⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact71, fact73, fact75, fact181, fact182, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact141, fact104, fact77, fact107, fact160, fact183, fact111, fact102, fact184, fact185, fact161, fact186, fact125, fact187, fact166, fact129, fact170, fact172, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact71) (dec_true fact73) (dec_true fact75) (dec_false fact181) (dec_false fact182) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact141) (dec_true fact104) (dec_false fact77) (dec_false fact107) (dec_true fact160) (dec_true fact183) (dec_false fact111) (dec_false fact102) (dec_false fact184) (dec_false fact185) (dec_false fact161) (dec_false fact186) (dec_false fact125) (dec_false fact187) (dec_false fact166) (dec_false fact129) (dec_true fact170) (dec_true fact172) (dec_true fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact120, fact134⟩, realises76⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact193, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact216, fact215, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact193) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact216) (dec_false fact215) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact221, fact222⟩, realises83⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact225, fact226, Shared02.fact363, fact227, fact229, fact228, fact230, fact231, fact232, fact233, fact234, fact235, Shared02.fact353, fact236, fact237, fact238, Shared02.fact362, Shared02.fact367, fact239, Shared02.fact360, fact241, fact242, Shared02.fact336, fact243, fact244, fact245, Shared02.fact351, Shared02.fact349, Shared02.fact352, Shared02.fact348, Shared02.fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact225) (dec_false fact226) (dec_false Shared02.fact363) (dec_false fact227) (dec_false fact229) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true Shared02.fact353) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true Shared02.fact362) (dec_true Shared02.fact367) (dec_false fact239) (dec_false Shared02.fact360) (dec_false fact241) (dec_false fact242) (dec_true Shared02.fact336) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false Shared02.fact351) (dec_true Shared02.fact349) (dec_true Shared02.fact352) (dec_true Shared02.fact348) (dec_true Shared02.fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared02.fact334, Shared02.fact366⟩, realises144⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact247, fact248, fact249, fact250, fact253, fact252, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact275, fact274, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact253) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact275) (dec_false fact274) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact280, fact281⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact282, fact283, fact284, fact285, fact288, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact310, fact309, fact311, fact312, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact288) (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact309) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact315, fact316⟩, realises147⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact318, fact319, fact320, fact321, fact324, fact323, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact324) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact350, fact351⟩, realises148⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact352, fact353, fact354, fact355, fact358, fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact358) (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact384, fact385⟩, realises149⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact415, fact416, fact417, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_true fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact421, fact422⟩, realises151⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact452, fact453, fact454, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_true fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact458, fact459⟩, realises152⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
