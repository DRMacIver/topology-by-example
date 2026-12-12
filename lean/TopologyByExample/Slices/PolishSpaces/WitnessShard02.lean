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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp1 := (TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev sp2 := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp3 := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp4 := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp5 := (ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp6 := (Circle) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := (Circle) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp8 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev sp9 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp10 := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
private noncomputable abbrev sp11 := unitInterval × unitInterval
private theorem fact0 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact1 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact2 : PreconnectedSpace (sp2) :=
  propLogic21 _ _ _ fact1 Shared00.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic21 _ _ _ fact4 Shared00.fact316 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact9 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h11 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic120 _ _ _ fact11 Shared00.fact339 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic38 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic44 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact16 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic44 _ _ _ fact1 fact21 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h48 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact25 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact26 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ fact26 fact16 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact27 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(DiscreteTopology (sp2)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic112 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact31 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic10 _ _ _ fact30 fact16 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic121 _ _ _ fact31 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact34 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact35 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic21 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic64 _ _ _ _ fact1 fact26 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact37 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ _ _ fact35 fact26 fact36 Shared00.fact344 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact39 : ContractibleSpace (sp2) :=
  propLogic48 _ _ _ fact38 Shared00.fact315 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic77 _ _ _ Shared00.fact333 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(CompactSpace (sp2)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic45 _ _ _ Shared00.fact310 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(LocallyCompactSpace (sp2)) :=
  have _h91 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic77 _ _ _ Shared00.fact335 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(SigmaCompactSpace (sp2)) :=
  have _h95 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic45 _ _ _ Shared00.fact309 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  have _h102 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  propLogic16 _ _ fact44 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ fact45 Shared00.fact337 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic51 _ _ _ fact36 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h109 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h110 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic45 _ _ _ Shared00.fact346 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic123 _ _ _ fact48 fact46 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic25 _ _ _ fact33 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : SecondCountableTopology (sp2) :=
  propLogic21 _ _ _ fact52 Shared00.fact322 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic21 _ _ _ fact24 fact44 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic21 _ _ _ fact54 Shared00.fact311 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact56 : BaireSpace (sp2) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact2 fact53 fact56 fact49 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact60 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h132 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h133 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic121 _ _ _ fact59 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h137 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h136 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic72 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h137
  exact h136
private theorem fact62 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h138 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h139 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic125 _ _ _ _ _ fact30 fact61 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h142 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h143 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact14 Shared00.fact340 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h146 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h147 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic77 _ _ _ Shared00.fact329 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h150 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h151 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic77 _ _ _ Shared00.fact328 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h154 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h155 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic77 _ _ _ Shared00.fact324 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h158 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h159 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic77 _ _ _ Shared00.fact323 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic21 _ _ _ fact68 Shared00.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact157 Shared01.fact128 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact71 : PreconnectedSpace (sp3) :=
  propLogic39 _ _ _ fact70 Shared00.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact72 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact156 Shared01.fact127 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic39 _ _ _ fact72 Shared00.fact316 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact74 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact173 Shared01.fact141 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact75 : LocallyConnectedSpace (sp3) :=
  propLogic39 _ _ _ fact74 Shared00.fact336 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact76 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty ℝ := by
  have h180 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h182 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h181 : Nonempty ℝ := condition77
  let : Nonempty ℝ := h181
  have h183 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h183
  have h179 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h179
private theorem fact80 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h184 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic117 _ _ _ fact80 Shared00.fact339 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h191 : Nonempty ℝ := condition77
  have _h192 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact143 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h194 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h195 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact83 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h199 : Nonempty ℝ := condition77
  have _h200 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact150 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h202 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h203 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact85 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact87 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h207 : Nonempty ℝ := condition77
  have _h208 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact151 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact88 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h210 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h211 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact87 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact89 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h215 : Nonempty ℝ := condition77
  have _h216 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact152 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h218 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h219 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact89 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h223 : Nonempty ℝ := condition77
  have _h224 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact146 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h226 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h227 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact91 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact93 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h231 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic12 _ _ Shared02.fact160 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact94 : ¬(DiscreteTopology (sp3)) :=
  have _h233 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic112 _ _ fact93 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h237 : Nonempty ℝ := condition77
  have _h238 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic164 _ _ _ Shared01.fact144 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h240 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h241 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic114 _ _ _ fact95 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact97 : BaireSpace ℝ :=
  propLogic0 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
private theorem fact98 : TopologyByExample.KCSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact133 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact99 : TopologyByExample.WellFilteredSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact100 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  have _h251 : Nonempty ℝ := condition77
  have _h252 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic165 _ _ _ _ _ _ _ fact97 Shared01.fact140 fact99 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact101 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact232 Shared01.fact134 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic163 _ _ _ Shared01.fact137 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h258 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h259 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ _ _ fact100 fact101 fact102 Shared00.fact344 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact104 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact105 : ContractibleSpace (sp3) :=
  propLogic78 _ _ _ fact104 Shared00.fact315 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic114 _ _ _ fact76 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h267 : Nonempty ℝ := condition77
  have _h268 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared01.fact122 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(CompactSpace (sp3)) :=
  have _h270 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h271 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact107 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(LocallyCompactSpace (sp3)) :=
  have _h274 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h275 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic115 _ _ _ Shared00.fact335 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact110 : ¬(SigmaCompactSpace (sp3)) :=
  have _h278 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h279 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic60 _ _ _ Shared00.fact309 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic166 _ _ _ Shared02.fact182 Shared01.fact142 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic81 _ _ _ fact111 Shared00.fact337 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic61 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact114 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h289 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h290 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic60 _ _ _ Shared00.fact346 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic123 _ _ _ fact114 fact112 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact117 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact178 Shared01.fact147 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact118 : SecondCountableTopology (sp3) :=
  propLogic39 _ _ _ fact117 Shared00.fact322 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact149 Shared01.fact126 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic39 _ _ _ fact119 Shared00.fact311 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact121 : BaireSpace (sp3) :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic124 _ _ _ _ _ fact71 fact118 fact121 fact115 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h311 : Nonempty ℝ := condition77
  have _h312 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic164 _ _ _ Shared01.fact145 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h314 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h315 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic114 _ _ _ fact124 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h319 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h320 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic117 _ _ _ fact83 Shared00.fact340 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h322 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h317 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact118 fact126 h322
  exact h317
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h324 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h325 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic114 _ _ _ fact128 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact130 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h328 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h329 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic115 _ _ _ Shared00.fact328 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h332 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h333 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic115 _ _ _ Shared00.fact324 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h336 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h337 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic115 _ _ _ Shared00.fact323 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact133 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact192 Shared01.fact148 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic39 _ _ _ fact133 Shared00.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty (ℕ → ℝ) := by
  have h344 : Nonempty (ℕ → ℝ) := inferInstance
  exact h344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty unitInterval := by
  have h347 : Nonempty unitInterval := inferInstance
  exact h347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h348 : Nonempty unitInterval := condition136
  let : Nonempty unitInterval := h348
  have h346 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h346
private theorem fact138 : ¬(PreconnectedSpace (sp4)) :=
  have _h345 : Nonempty (ℕ → ℝ) := condition135
  have _h349 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact139 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h352 : Nonempty (ℕ → ℝ) := condition135
  have _h353 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact140 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact318 Shared03.fact494 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact141 : LocallyConnectedSpace (sp4) :=
  propLogic78 _ _ _ Shared02.fact249 fact140 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact143 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic61 _ _ _ Shared02.fact244 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact144 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact292 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic60 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact147 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact359 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact148 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic60 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact149 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact363 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact150 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic60 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact151 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact370 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic60 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared01.fact495 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic60 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact155 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact291 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact156 : ¬(DiscreteTopology (sp4)) :=
  propLogic60 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact157 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared03.fact358 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic60 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact159 : ¬(ContractibleSpace (sp4)) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact160 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact161 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact234 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact162 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact248 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact163 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact256 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact164 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic155 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic60 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact166 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic156 _ _ _ Shared03.fact489 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact167 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic80 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact168 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic162 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact242 fact166 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact169 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact170 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact344 Shared03.fact188 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact171 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact486 Shared03.fact177 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact173 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ Shared02.fact255 fact170 Shared02.fact245 fact171 fact172 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact174 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact175 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic167 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic115 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact177 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact269 Shared03.fact155 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h430 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic168 _ _ _ _ _ Shared02.fact237 Shared02.fact247 fact177 Shared02.fact234 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact179 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic61 _ _ _ Shared02.fact243 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact180 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact241 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact181 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact240 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact182 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact239 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact183 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact259 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact271 Shared03.fact148 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact185 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic78 _ _ _ Shared02.fact236 fact184 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact186 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic78 _ _ _ Shared02.fact255 fact170 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty (ℕ → ℕ) := by
  have h449 : Nonempty (ℕ → ℕ) := inferInstance
  exact h449
private theorem fact188 : ¬(PreconnectedSpace (sp8)) :=
  have _h450 : Nonempty (ℕ → ℕ) := condition187
  have _h451 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h454 : Nonempty (ℕ → ℕ) := condition187
  have _h455 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact190 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic45 _ _ _ fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic45 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic45 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic45 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic45 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact200 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic45 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact202 : ¬(ContractibleSpace (sp8)) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact204 : ¬(CompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact205 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact206 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic45 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact208 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic62 _ _ _ Shared03.fact45 fact102 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h494 : Nonempty (ℕ → ℕ) := condition187
  have _h495 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic150 _ _ _ Shared03.fact48 fact74 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact211 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact170 Shared01.fact140 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic169 _ _ _ _ _ _ _ _ _ _ Shared03.fact19 fact133 Shared03.fact22 fact211 fact212 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic121 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact216 : SecondCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared03.fact28 fact117 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic45 _ _ _ fact217 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h512 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h507 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact216 fact218 h512
  exact h507
private theorem fact220 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic45 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact221 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact222 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact36 fact221 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact223 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact153 Shared01.fact130 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact25 fact223 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact225 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact176 Shared01.fact139 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact226 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ Shared01.fact123 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact227 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact179 fact226 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact228 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ fact225 fact227 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ fact228 fact221 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact56 fact229 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact6 fact119 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact232 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic48 _ _ _ Shared03.fact19 fact133 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact233 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic117 _ _ _ Shared02.fact159 Shared01.fact136 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact234 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact235 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic33 _ _ _ Shared02.fact195 Shared01.fact149 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h548 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h547 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact117 fact217 h548
  exact h547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h551 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h551
private theorem fact241 : ¬(PreconnectedSpace (sp0)) :=
  have _h550 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  have _h552 : Nonempty TopologyByExample.RationalTangentDisc := condition240
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h555 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  have _h556 : Nonempty TopologyByExample.RationalTangentDisc := condition240
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : LocallyConnectedSpace (sp0) :=
  propLogic48 _ _ _ fact140 Shared03.fact320 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic45 _ _ _ Shared03.fact413 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact248 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact249 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic51 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic51 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic51 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact252 : ¬(DiscreteTopology (sp0)) :=
  propLogic51 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact242 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact255 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact256 : ¬(CompactSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact257 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact498 Shared03.fact504 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact259 : SigmaCompactSpace (sp0) :=
  propLogic48 _ _ _ fact258 Shared03.fact348 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact260 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic51 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact261 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic170 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic171 _ _ _ _ _ _ _ _ _ _ _ _ _ fact166 Shared03.fact305 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact262 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact264 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact337 Shared03.fact184 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact265 : SecondCountableTopology (sp0) :=
  propLogic48 _ _ _ fact264 Shared03.fact342 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact266 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic153 _ _ _ Shared01.fact491 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic51 _ _ _ fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact268 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic103 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact269 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact270 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic121 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact271 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic45 _ _ _ Shared03.fact411 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h617 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h614 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact265 fact271 h617
  exact h614
private theorem fact273 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact410 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact274 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact478 Shared03.fact513 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact274 Shared03.fact412 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact276 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact474 Shared03.fact482 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact277 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact276 Shared03.fact409 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact278 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact503 Shared03.fact514 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact278 Shared03.fact426 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic48 _ _ _ fact184 Shared03.fact273 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact281 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic48 _ _ _ fact170 Shared03.fact341 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition282 : Nonempty ℕ := by
  have h639 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h639
  have h638 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h639
    exact (inferInstance))
  exact h638
private theorem fact283 : ¬(PreconnectedSpace (sp10)) :=
  have _h637 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h640 : Nonempty ℕ := condition282
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact284 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h643 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h644 : Nonempty ℕ := condition282
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact285 : LocallyConnectedSpace (sp10) :=
  propLogic78 _ _ _ fact74 Shared03.fact217 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact286 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact287 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic61 _ _ _ fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic61 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact290 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic61 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact291 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic61 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic61 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic61 _ _ _ fact91 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact294 : ¬(DiscreteTopology (sp10)) :=
  propLogic61 _ _ _ fact93 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact295 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic61 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact296 : ¬(ContractibleSpace (sp10)) :=
  propLogic5 _ _ fact284 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact297 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact298 : ¬(CompactSpace (sp10)) :=
  propLogic61 _ _ _ fact107 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact299 : LocallyCompactSpace (sp10) :=
  propLogic78 _ _ _ fact211 Shared03.fact218 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact300 : SigmaCompactSpace (sp10) :=
  propLogic78 _ _ _ fact235 Shared03.fact233 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic61 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact302 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic80 _ _ _ Shared01.fact356 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h683 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h684 : Nonempty ℕ := condition282
  propLogic172 _ _ _ _ _ fact85 Shared03.fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact304 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact305 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ fact133 Shared03.fact18 fact102 Shared03.fact0 fact212 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact307 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic114 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact308 : SecondCountableTopology (sp10) :=
  propLogic78 _ _ _ fact117 Shared03.fact27 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact309 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic61 _ _ _ fact217 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h699 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h694 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact308 fact309 h699
  exact h694
private theorem fact311 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic61 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact312 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic78 _ _ _ fact221 Shared02.fact72 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact313 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic78 _ _ _ fact223 Shared03.fact202 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic78 _ _ _ fact229 Shared02.fact104 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic78 _ _ _ fact119 Shared03.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact316 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic78 _ _ _ fact133 Shared03.fact18 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition317 : Nonempty Circle := by
  have h713 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty TopologyByExample.MetricFan := by
  have h715 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h715
private theorem fact319 : ¬(PreconnectedSpace (sp6)) :=
  have _h714 : Nonempty Circle := condition317
  have _h716 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic45 _ _ _ Shared03.fact115 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h719 : Nonempty Circle := condition317
  have _h720 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic45 _ _ _ Shared03.fact135 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h723 : Nonempty Circle := condition317
  have _h724 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic45 _ _ _ Shared03.fact133 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic120 _ _ _ Shared01.fact65 Shared03.fact142 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact324 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h731 : Nonempty Circle := condition317
  have _h732 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic51 _ _ _ Shared02.fact395 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h735 : Nonempty Circle := condition317
  have _h736 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic51 _ _ _ Shared02.fact391 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h739 : Nonempty Circle := condition317
  have _h740 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic51 _ _ _ Shared02.fact397 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h743 : Nonempty Circle := condition317
  have _h744 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic51 _ _ _ Shared02.fact405 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h747 : Nonempty Circle := condition317
  have _h748 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic51 _ _ _ Shared01.fact79 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(DiscreteTopology (sp6)) :=
  have _h751 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic112 _ _ Shared02.fact373 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h754 : Nonempty Circle := condition317
  have _h755 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic121 _ _ _ Shared02.fact380 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h758 : Nonempty Circle := condition317
  have _h759 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact366 Shared03.fact105 Shared03.fact136 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(ContractibleSpace (sp6)) :=
  propLogic51 _ _ _ Shared01.fact50 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic121 _ _ _ Shared01.fact66 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(CompactSpace (sp6)) :=
  have _h766 : Nonempty Circle := condition317
  have _h767 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic45 _ _ _ Shared03.fact108 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(LocallyCompactSpace (sp6)) :=
  have _h770 : Nonempty Circle := condition317
  have _h771 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic77 _ _ _ Shared03.fact102 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : SigmaCompactSpace (sp6) :=
  propLogic21 _ _ _ Shared02.fact386 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact75 Shared03.fact134 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic51 _ _ _ Shared02.fact374 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h781 : Nonempty Circle := condition317
  have _h782 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic45 _ _ _ Shared03.fact107 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic123 _ _ _ fact339 fact337 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact341 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact342 : SecondCountableTopology (sp6) :=
  propLogic21 _ _ _ Shared02.fact353 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : T2Space (sp6) :=
  propLogic21 _ _ _ Shared02.fact388 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic116 _ _ _ _ _ fact336 fact342 fact343 fact335 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp6)))
private theorem fact345 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact346 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h796 : Nonempty Circle := condition317
  have _h797 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic121 _ _ _ Shared01.fact78 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h800 : Nonempty Circle := condition317
  have _h801 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic125 _ _ _ _ _ Shared02.fact341 Shared02.fact372 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h804 : Nonempty Circle := condition317
  have _h805 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic121 _ _ _ Shared02.fact362 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : RegularSpace (sp6) :=
  propLogic21 _ _ _ Shared02.fact354 Shared03.fact138 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : T1Space (sp6) :=
  propLogic21 _ _ _ Shared02.fact389 Shared03.fact125 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic69 _ _ _ _ _ fact336 fact349 fact350 fact331 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact352 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact353 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic21 _ _ _ Shared02.fact355 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : NormalSpace (sp6) :=
  propLogic173 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact341 Shared02.fact354 Shared02.fact353 Shared03.fact119 Shared03.fact118 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic33 _ _ _ fact354 fact352 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic21 _ _ _ Shared02.fact345 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic21 _ _ _ Shared02.fact352 Shared03.fact140 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(PreconnectedSpace (sp7)) :=
  have _h826 : Nonempty Circle := condition317
  have _h827 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h830 : Nonempty Circle := condition317
  have _h831 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic45 _ _ _ Shared03.fact133 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact362 : T1Space (sp7) :=
  propLogic48 _ _ _ Shared02.fact389 Shared03.fact125 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact395 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact365 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact391 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact397 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact405 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact79 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(DiscreteTopology (sp7)) :=
  propLogic51 _ _ _ Shared02.fact373 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact380 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic48 _ _ _ Shared02.fact366 Shared03.fact129 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : ¬(ContractibleSpace (sp7)) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact373 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact374 : ¬(CompactSpace (sp7)) :=
  propLogic45 _ _ _ Shared03.fact108 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic45 _ _ _ Shared03.fact102 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : SigmaCompactSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact386 Shared03.fact141 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact75 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic53 _ _ _ Shared03.fact130 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition379 : Nontrivial Circle := by
  have h872 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h872
private theorem fact380 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h873 : Nontrivial Circle := condition379
  have _h874 : Nonempty TopologyByExample.MetricFan := condition318
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact49 Shared03.fact136 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact381 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact382 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic174 _ _ _ _ _ _ _ Shared02.fact353 Shared03.fact123 Shared03.fact109 Shared03.fact121 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic5 _ _ fact381 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact384 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic121 _ _ _ Shared01.fact78 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : SecondCountableTopology (sp7) :=
  propLogic48 _ _ _ Shared02.fact353 Shared03.fact123 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic51 _ _ _ Shared02.fact362 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h889 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h884 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact385 fact386 h889
  exact h884
private theorem fact388 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact349 Shared03.fact120 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact350 Shared03.fact127 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact355 Shared03.fact116 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact391 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact400 Shared03.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact392 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact345 Shared03.fact111 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact393 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic48 _ _ _ Shared02.fact352 Shared03.fact140 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition394 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h904 : Nonempty Circle := condition317
  let : Nonempty Circle := h904
  have h903 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h903
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition395 : Nonempty Bool := by
  have h907 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h907
  have h906 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h907
    exact (inferInstance))
  exact h906
private theorem fact396 : ¬(PreconnectedSpace (sp9)) :=
  have _h905 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition394
  have _h908 : Nonempty Bool := condition395
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h911 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition394
  have _h912 : Nonempty Bool := condition395
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact398 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact379 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact399 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact400 : T1Space (sp9) :=
  propLogic48 _ _ _ Shared02.fact390 Shared03.fact164 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact401 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact396 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ _ fact400 fact401 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact403 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact392 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact404 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact398 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact406 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact406 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact383 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact407 : ¬(DiscreteTopology (sp9)) :=
  propLogic51 _ _ _ Shared02.fact361 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact408 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact381 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact409 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic48 _ _ _ Shared02.fact368 Shared02.fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact410 : ¬(ContractibleSpace (sp9)) :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact411 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact412 : CompactSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact342 Shared03.fact155 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact413 : LocallyCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact378 Shared03.fact177 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact414 : SigmaCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact387 Shared03.fact504 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact415 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic45 _ _ _ Shared02.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact416 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic53 _ _ _ Shared03.fact489 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact417 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h953 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition394
  have _h954 : Nonempty Bool := condition395
  propLogic150 _ _ _ Shared02.fact379 Shared03.fact494 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact418 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic5 _ _ fact417 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact419 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic21 _ _ _ Shared02.fact348 Shared03.fact235 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact420 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic5 _ _ fact418 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact421 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic77 _ _ _ Shared02.fact36 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact422 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared02.fact342 Shared03.fact155 Shared02.fact376 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact423 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic51 _ _ _ Shared02.fact363 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact424 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact360 Shared03.fact512 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact425 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact365 Shared03.fact513 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact426 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact358 Shared03.fact482 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact427 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact404 Shared03.fact514 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact428 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact346 Shared03.fact148 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact429 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic48 _ _ _ Shared02.fact385 Shared03.fact188 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact430 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h981 : Nonempty unitInterval := condition136
  have _h982 : Nonempty Bool := condition395
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact431 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h985 : Nonempty unitInterval := condition136
  have _h986 : Nonempty Bool := condition395
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact432 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact430 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact433 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact351 Shared03.fact164 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact434 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic2 _ _ _ fact433 fact145 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact435 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact479 Shared02.fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact436 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact437 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact438 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h1001 : Nonempty unitInterval := condition136
  have _h1002 : Nonempty Bool := condition395
  propLogic172 _ _ _ _ _ Shared03.fact359 Shared03.fact236 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact439 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact438 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact440 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact439 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1009 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h1008 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic175 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact269 Shared03.fact155 Shared01.fact467 Shared02.fact25 h1009
    exact h1008
private theorem fact442 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared03.fact336 Shared03.fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact443 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic154 _ _ _ Shared01.fact476 Shared03.fact512 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact444 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared01.fact49 Shared03.fact282 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact445 : TopologyByExample.PathPreconnectedSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared01.fact48 Shared03.fact327 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact446 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared01.fact72 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact447 : ¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval)) :=
  propLogic120 _ _ _ Shared01.fact65 Shared03.fact299 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval)) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle × unitInterval)))
private theorem fact449 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval)) :=
  have _h1025 : Nonempty Circle := condition317
  have _h1026 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared02.fact395 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact450 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h1029 : Nonempty Circle := condition317
  have _h1030 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared02.fact391 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact451 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h1033 : Nonempty Circle := condition317
  have _h1034 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared02.fact397 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact452 : ¬(ZeroDimensionalSpace (Circle × unitInterval)) :=
  have _h1037 : Nonempty Circle := condition317
  have _h1038 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared02.fact405 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (unitInterval)))
private theorem fact453 : ¬(TopologyByExample.ScatteredSpace (Circle × unitInterval)) :=
  have _h1041 : Nonempty Circle := condition317
  have _h1042 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared01.fact79 («conditional_rule.product-scattered» (X := (Circle)) (Y := (unitInterval)))
private theorem fact454 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h1045 : Nonempty unitInterval := condition136
  propLogic12 _ _ Shared02.fact373 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact455 : ¬(TopologyByExample.PunctiformSpace (Circle × unitInterval)) :=
  have _h1048 : Nonempty Circle := condition317
  have _h1049 : Nonempty unitInterval := condition136
  propLogic177 _ _ _ Shared02.fact380 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact456 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) :=
  have _h1052 : Nonempty Circle := condition317
  have _h1053 : Nonempty unitInterval := condition136
  propLogic178 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact44 Shared02.fact389 Shared02.fact374 Shared03.fact359 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact457 : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic176 _ _ _ Shared01.fact50 («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem fact458 : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogic177 _ _ _ Shared01.fact66 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact459 : CompactSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact341 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact460 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact377 Shared01.fact486 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact461 : SigmaCompactSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact386 Shared01.fact498 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact462 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval)) :=
  propLogic179 _ _ _ Shared01.fact75 Shared01.fact490 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact463 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic176 _ _ _ Shared02.fact374 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
private theorem fact464 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact465 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic5 _ _ fact464 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact466 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact353 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact467 : TopologyByExample.KCSpace unitInterval :=
  propLogic0 _ _ Shared03.fact287 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact468 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact469 : BaireSpace (Circle × unitInterval) :=
  have _h1079 : Nonempty Circle := condition317
  have _h1080 : Nonempty unitInterval := condition136
  propLogic180 _ _ _ _ _ _ _ Shared01.fact44 Shared01.fact486 fact468 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact470 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic124 _ _ _ _ _ fact444 fact466 fact469 fact464 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact471 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact472 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h1086 : Nonempty Circle := condition317
  have _h1087 : Nonempty unitInterval := condition136
  propLogic177 _ _ _ Shared01.fact78 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact473 : ¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder) :=
  have _h1090 : Nonempty Circle := condition317
  have _h1091 : Nonempty unitInterval := condition136
  propLogic181 _ _ _ _ _ Shared02.fact341 Shared02.fact372 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact474 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval)) :=
  have _h1094 : Nonempty Circle := condition317
  have _h1095 : Nonempty unitInterval := condition136
  propLogic120 _ _ _ Shared02.fact395 Shared03.fact292 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (unitInterval)))
private theorem fact475 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem fact476 : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogic182 _ _ _ _ _ Shared02.fact351 Shared03.fact317 Shared02.fact377 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact477 : TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic33 _ _ _ fact476 fact459 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × unitInterval)))
private theorem fact478 : TopologyByExample.CountableDimensionalSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact355 Shared01.fact474 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (unitInterval)))
private theorem fact479 : NormalSpace unitInterval :=
  propLogic6 _ _ Shared01.fact468 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
private theorem fact480 : PerfectlyNormalSpace unitInterval :=
  propLogic6 _ _ Shared03.fact268 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact481 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
private theorem fact482 : NormalSpace (Circle × unitInterval) :=
  propLogic183 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact341 Shared02.fact354 Shared02.fact353 fact479 fact481 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact483 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic33 _ _ _ fact482 fact477 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × unitInterval)))
private theorem fact484 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact345 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact485 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ Shared02.fact352 Shared03.fact344 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact486 : PreconnectedSpace (sp11) :=
  propLogic82 _ _ Shared03.fact282 Shared03.fact282 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact487 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic82 _ _ Shared03.fact327 Shared03.fact327 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact488 : LocallyConnectedSpace (sp11) :=
  propLogic82 _ _ Shared03.fact318 Shared03.fact318 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact489 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic184 _ _ Shared03.fact299 Shared03.fact299 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact490 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact491 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h1128 : Nonempty unitInterval := condition136
  have _h1129 : Nonempty unitInterval := condition136
  propLogic67 _ _ Shared03.fact292 («conditional_rule.product-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact492 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h1132 : Nonempty unitInterval := condition136
  have _h1133 : Nonempty unitInterval := condition136
  propLogic67 _ _ Shared03.fact359 («conditional_rule.product-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact493 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h1136 : Nonempty unitInterval := condition136
  have _h1137 : Nonempty unitInterval := condition136
  propLogic67 _ _ Shared03.fact363 («conditional_rule.product-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1140 : Nonempty unitInterval := condition136
  have _h1141 : Nonempty unitInterval := condition136
  propLogic67 _ _ Shared03.fact370 («conditional_rule.product-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact495 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h1144 : Nonempty unitInterval := condition136
  have _h1145 : Nonempty unitInterval := condition136
  propLogic67 _ _ Shared01.fact495 («conditional_rule.product-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact496 : ¬(DiscreteTopology (sp11)) :=
  have _h1148 : Nonempty unitInterval := condition136
  propLogic12 _ _ Shared03.fact291 («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact497 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  have _h1151 : Nonempty unitInterval := condition136
  have _h1152 : Nonempty unitInterval := condition136
  propLogic83 _ _ Shared03.fact358 («conditional_rule.product-punctiform-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact498 : CountablyCompactSpace unitInterval :=
  propLogic6 _ _ Shared03.fact269 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact499 : RegularSpace unitInterval :=
  propLogic6 _ _ Shared03.fact268 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact500 : BaireSpace unitInterval :=
  propLogic21 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact501 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  have _h1161 : Nonempty unitInterval := condition136
  have _h1162 : Nonempty unitInterval := condition136
  propLogic185 _ _ _ _ _ _ _ fact500 Shared03.fact351 Shared01.fact483 Shared03.fact359 («conditional_rule.product-cds-polish-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact502 : ContractibleSpace (sp11) :=
  propLogic63 _ _ Shared01.fact471 Shared01.fact471 («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact503 : TopologyByExample.FixedPointProperty (sp11) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem fact504 : CompactSpace (sp11) :=
  propLogic82 _ _ Shared03.fact269 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact505 : LocallyCompactSpace (sp11) :=
  propLogic82 _ _ Shared01.fact486 Shared01.fact486 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact506 : SigmaCompactSpace (sp11) :=
  propLogic82 _ _ Shared01.fact498 Shared01.fact498 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact507 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic65 _ _ Shared01.fact490 Shared01.fact490 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact508 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic67 _ _ Shared01.fact483 («conditional_rule.product-has-isolated-point» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact509 : ¬(TopologyByExample.HomogeneousSpace (sp11)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem fact510 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic5 _ _ fact509 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact511 : SecondCountableTopology (sp11) :=
  propLogic82 _ _ Shared03.fact337 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact512 : BaireSpace (sp11) :=
  have _h1182 : Nonempty unitInterval := condition136
  have _h1183 : Nonempty unitInterval := condition136
  propLogic186 _ _ _ _ _ fact500 Shared01.fact486 fact468 («conditional_rule.product-baire-transfers» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact513 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic124 _ _ _ _ _ fact486 fact511 fact512 fact509 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact514 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic5 _ _ fact510 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact515 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h1189 : Nonempty unitInterval := condition136
  have _h1190 : Nonempty unitInterval := condition136
  propLogic83 _ _ Shared01.fact494 («conditional_rule.product-rigid-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact516 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h1194 : Nonempty unitInterval := condition136
  have _h1195 : Nonempty unitInterval := condition136
  propLogic184 _ _ Shared03.fact292 Shared03.fact292 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h1197 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h1192 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact511 fact516 h1197
  exact h1192
private theorem fact518 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem fact519 : TopologyByExample.CWComplexSpace (sp11) :=
  propLogic187 _ _ _ Shared03.fact317 Shared03.fact317 Shared01.fact486 («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact520 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic33 _ _ _ fact519 fact504 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (sp11)))
private theorem fact521 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic82 _ _ Shared01.fact474 Shared01.fact474 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact522 : NormalSpace (sp11) :=
  propLogic188 _ _ _ _ _ _ Shared03.fact269 fact499 Shared03.fact337 fact479 fact481 («conditional_rule.product-normal-compact-regular-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact523 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic33 _ _ _ fact522 fact520 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
private theorem fact524 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic82 _ _ Shared03.fact271 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact525 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic82 _ _ Shared03.fact344 Shared03.fact344 (fun _ _ ↦ «conditional_rule.product-separable» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition526 : Nonempty TopologyByExample.ClopenDispersionTree.Space := by
  have h1213 : Nonempty TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition527 : Nonempty TopologyByExample.RSWSpace := by
  have h1215 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h1215
private theorem fact528 : ¬(PreconnectedSpace (sp1)) :=
  have _h1214 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition526
  have _h1216 : Nonempty TopologyByExample.RSWSpace := condition527
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact529 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1219 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition526
  have _h1220 : Nonempty TopologyByExample.RSWSpace := condition527
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact530 : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact531 : TopologyByExample.BiconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact532 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact533 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact532 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact534 : T2Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact535 : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) := TopologyByExample.clopenDispersionTree_not_subsingleton
private theorem fact536 : ¬(LocallyConnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic64 _ _ _ _ fact531 fact534 fact535 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact537 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact536 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact538 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic5 _ _ fact528 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact539 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact540 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic32 _ _ _ fact531 fact534 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact541 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic48 _ _ _ fact540 Shared02.fact318 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact542 : PreconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact531 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact543 : ¬(TotallyDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic44 _ _ _ fact542 fact535 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact544 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact543 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact545 : ¬(TotallySeparatedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic4 _ _ fact543 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact546 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic51 _ _ _ fact545 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact547 : T1Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact548 : T0Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact549 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic38 _ _ _ fact548 fact545 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact551 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic22 _ _ _ fact547 fact543 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact552 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic51 _ _ _ fact551 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact553 : ¬(DiscreteTopology TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic72 _ _ _ fact542 fact535 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact554 : ¬(DiscreteTopology (sp1)) :=
  propLogic51 _ _ _ fact553 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact555 : TopologyByExample.PunctiformSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic29 _ _ _ fact534 fact531 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact556 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic48 _ _ _ fact555 Shared02.fact315 («conditional_rule.sum-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact557 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact558 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic48 _ _ _ fact557 Shared02.fact312 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact559 : ¬(ContractibleSpace (sp1)) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact560 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact561 : ¬(CompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic189 _ _ _ _ fact534 fact531 fact535 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact562 : ¬(CompactSpace (sp1)) :=
  propLogic51 _ _ _ fact561 («conditional_rule.sum-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact563 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic190 _ _ _ _ fact534 fact531 fact535 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact564 : ¬(LocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic5 _ _ fact563 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact565 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact564 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact566 : ParacompactSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact567 : NormalSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic21 _ _ _ fact566 fact534 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact568 : ¬(SigmaCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic191 _ _ _ _ _ fact534 fact567 fact531 fact535 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact569 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact568 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact570 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic45 _ _ _ Shared02.fact314 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact571 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic53 _ _ _ Shared02.fact313 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition572 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := by
  have h1301 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1301
private theorem fact573 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1302 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition572
  have _h1303 : Nonempty TopologyByExample.RSWSpace := condition527
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ fact542 Shared02.fact311 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact574 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact573 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact575 : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact576 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact577 : BaireSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact578 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic192 _ _ _ _ fact530 fact547 fact535 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact579 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic124 _ _ _ _ _ fact542 fact575 fact577 fact578 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact580 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h1316 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition572
  have _h1317 : Nonempty TopologyByExample.RSWSpace := condition527
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ fact576 Shared02.fact301 fact542 Shared02.fact311 fact579 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact581 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact582 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic77 _ _ _ Shared02.fact316 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact583 : SecondCountableTopology (sp1) :=
  propLogic48 _ _ _ fact575 Shared02.fact302 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact584 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic10 _ _ _ fact542 fact536 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact585 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic51 _ _ _ fact584 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1330 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1323 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact583 fact585 h1330
  exact h1323
private theorem fact587 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic45 _ _ _ Shared02.fact310 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact588 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic45 _ _ _ Shared02.fact309 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact589 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic45 _ _ _ Shared02.fact304 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact590 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic45 _ _ _ Shared02.fact303 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact591 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic48 _ _ _ fact532 Shared02.fact297 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact592 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic48 _ _ _ fact576 Shared02.fact301 («conditional_rule.sum-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact593 : ¬(PreconnectedSpace (sp5)) :=
  have _h1344 : Nonempty ℝ := condition77
  have _h1345 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact594 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1348 : Nonempty ℝ := condition77
  have _h1349 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact595 : LocallyConnectedSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact173 fact140 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact596 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic5 _ _ fact593 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact597 : T1Space (sp5) :=
  propLogic78 _ _ _ Shared02.fact232 fact433 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact598 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic60 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact599 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ _ fact597 fact598 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact600 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic60 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact601 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic60 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact602 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic60 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact603 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic60 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact604 : ¬(DiscreteTopology (sp5)) :=
  propLogic60 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact605 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic60 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact606 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic78 _ _ _ Shared02.fact230 fact435 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact607 : ¬(ContractibleSpace (sp5)) :=
  propLogic5 _ _ fact594 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact608 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic4 _ _ fact593 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact609 : ¬(CompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact146 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact610 : LocallyCompactSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact170 fact171 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact611 : SigmaCompactSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact195 fact258 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact612 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic60 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact613 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic80 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact614 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic162 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact160 fact166 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact615 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ fact614 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact616 : SecondCountableTopology (sp5) :=
  propLogic78 _ _ _ Shared02.fact178 fact264 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact617 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic60 _ _ _ fact266 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact618 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic103 _ _ _ fact616 fact617 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact619 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ fact615 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact620 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic115 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact621 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1404 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic168 _ _ _ _ _ Shared02.fact157 Shared02.fact167 fact177 Shared02.fact146 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact622 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic78 _ _ _ Shared02.fact152 fact442 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact623 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact228 fact443 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact624 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact229 fact274 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact625 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact153 fact276 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact626 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact233 fact278 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact627 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact149 fact184 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact628 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic78 _ _ _ Shared02.fact192 fact170 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact2, fact5, fact9, fact12, fact13, fact15, fact17, fact19, fact23, fact28, fact29, fact32, fact37, fact39, fact40, fact41, fact42, fact43, fact46, fact47, fact49, fact50, fact57, fact58, fact60, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact2) (dec_true fact5) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact23) (dec_false fact28) (dec_false fact29) (dec_false fact32) (dec_false fact37) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact55, fact69⟩, realises7⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact71, fact73, fact75, fact81, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact103, fact105, fact106, fact108, fact109, fact110, fact112, fact113, fact115, fact116, fact122, fact123, fact125, fact127, fact126, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact71) (dec_true fact73) (dec_true fact75) (dec_false fact81) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact126) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact120, fact134⟩, realises8⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact138, fact139, fact141, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact143, fact159, fact160, fact161, fact162, fact163, fact165, fact167, fact168, fact169, fact173, fact174, fact176, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact138) (dec_false fact139) (dec_true fact141) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact143) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact173) (dec_false fact174) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact185, fact186⟩, realises24⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact188, fact189, fact190, fact191, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact193, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact213, fact214, fact215, fact219, fact218, fact220, fact222, fact224, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact193) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact219) (dec_false fact218) (dec_false fact220) (dec_true fact222) (dec_true fact224) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact231, fact232⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact70, fact72, fact74, fact233, fact234, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact192, fact104, fact76, fact107, fact211, fact235, fact111, fact102, fact236, fact237, fact212, fact238, fact124, fact239, fact217, fact128, fact221, fact223, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact70) (dec_true fact72) (dec_true fact74) (dec_false fact233) (dec_false fact234) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact192) (dec_true fact104) (dec_false fact76) (dec_false fact107) (dec_true fact211) (dec_true fact235) (dec_false fact111) (dec_false fact102) (dec_false fact236) (dec_false fact237) (dec_false fact212) (dec_false fact238) (dec_false fact124) (dec_false fact239) (dec_false fact217) (dec_false fact128) (dec_true fact221) (dec_true fact223) (dec_true fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact119, fact133⟩, realises76⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact241, fact242, fact243, fact244, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact245, fact254, fact255, fact256, fact257, fact259, fact260, fact261, fact262, fact263, fact268, fact269, fact270, fact272, fact271, fact273, fact275, fact277, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact245) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact272) (dec_false fact271) (dec_false fact273) (dec_true fact275) (dec_true fact277) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact280, fact281⟩, realises81⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact283, fact284, fact285, fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact287, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact310, fact309, fact311, fact312, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact287) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact309) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact315, fact316⟩, realises83⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact340, fact341, fact344, fact345, fact346, fact347, fact348, fact351, fact352, fact353, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_true fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact356, fact357⟩, realises108⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact358, fact359, fact360, fact361, fact364, fact363, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact380, fact381, fact382, fact383, fact384, fact387, fact386, fact388, fact389, fact390, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact364) (dec_false fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_true fact378) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact387) (dec_false fact386) (dec_true fact388) (dec_true fact389) (dec_true fact390) (dec_true fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact392, fact393⟩, realises133⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact396, fact397, fact398, fact399, fact402, fact401, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact402) (dec_false fact401) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact428, fact429⟩, realises148⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact430, fact431, fact140, fact432, fact434, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact435, fact436, fact437, fact177, fact171, fact258, fact164, fact166, fact438, fact439, fact172, fact440, fact175, fact441, fact442, fact443, fact274, fact276, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact430) (dec_false fact431) (dec_true fact140) (dec_false fact432) (dec_false fact434) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_true fact177) (dec_true fact171) (dec_true fact258) (dec_false fact164) (dec_true fact166) (dec_false fact438) (dec_false fact439) (dec_false fact172) (dec_false fact440) (dec_false fact175) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_true fact274) (dec_true fact276) (dec_true fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact184, fact170⟩, realises173⟩
-- 1110000000000001110000000000111: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × unitInterval)) ∧ (LocallyConnectedSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallySeparatedSpace (Circle × unitInterval))) ∧ (¬(ZeroDimensionalSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × unitInterval))) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval))) ∧ (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (CompactSpace (Circle × unitInterval)) ∧ (LocallyCompactSpace (Circle × unitInterval)) ∧ (SigmaCompactSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval)) := ⟨fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact470, fact471, fact472, fact473, fact474, fact475, fact477, fact478, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  Core.mk_realises 1879277575 (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_true fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact477) (dec_true fact478) (dec_true fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, ⟨fact484, fact485⟩, realises191⟩
-- 1110000000000111110000000000111: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (PreconnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (unitInterval × unitInterval)) ∧ (LocallyConnectedSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval × unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval × unitInterval))) ∧ (¬(DiscreteTopology (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (unitInterval × unitInterval))) ∧ (ContractibleSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (CompactSpace (unitInterval × unitInterval)) ∧ (LocallyCompactSpace (unitInterval × unitInterval)) ∧ (SigmaCompactSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval × unitInterval))) ∧ (¬(∃ o : LinearOrder (unitInterval × unitInterval), @OrderTopology (unitInterval × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval × unitInterval)) := ⟨fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact513, fact514, fact515, fact517, fact516, fact518, fact520, fact521, fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  Core.mk_realises 1879302151 (dec_true fact486) (dec_true fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact517) (dec_false fact516) (dec_false fact518) (dec_true fact520) (dec_true fact521) (dec_true fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  ⟨(unitInterval × unitInterval), inferInstance, ⟨fact524, fact525⟩, realises192⟩
-- 0000010000011000000100000000000: sum(clopen-dispersion-tree, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(PreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact528, fact529, fact537, fact538, fact539, fact541, fact544, fact546, fact550, fact552, fact554, fact556, fact558, fact559, fact560, fact562, fact565, fact569, fact570, fact571, fact573, fact574, fact580, fact581, fact582, fact586, fact585, fact587, fact588, fact589, fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (530464 : Nat).testBit i.val) :=
  Core.mk_realises 530464 (dec_false fact528) (dec_false fact529) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact541) (dec_false fact544) (dec_false fact546) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556) (dec_true fact558) (dec_false fact559) (dec_false fact560) (dec_false fact562) (dec_false fact565) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact573) (dec_false fact574) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact586) (dec_false fact585) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact591, fact592⟩, realises204⟩
-- 0010000000001000110100000011111: sum(real-line, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) := ⟨fact593, fact594, fact595, fact596, fact599, fact598, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  Core.mk_realises 2081099780 (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_false fact599) (dec_false fact598) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_true fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact627, fact628⟩, realises213⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
