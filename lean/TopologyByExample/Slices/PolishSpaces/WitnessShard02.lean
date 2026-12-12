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
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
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
import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.PolishSpacesClassic2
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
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
private noncomputable abbrev sp0 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev sp1 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp2 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp4 := (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp5 := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp6 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp7 := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp8 := (ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp9 := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp10 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp11 := (TopologyByExample.CombSpace) ⊕ (ℕ)
private noncomputable abbrev sp12 := unitInterval × unitInterval
private theorem fact0 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact1 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact2 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ _ fact1 Shared01.fact359 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic1 _ _ _ fact4 Shared01.fact358 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact9 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h11 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic135 _ _ _ fact11 Shared01.fact376 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic15 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact16 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ _ fact1 fact21 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h48 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact25 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact26 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic16 _ _ _ fact26 fact16 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic69 _ _ _ fact27 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(DiscreteTopology (sp3)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic42 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact31 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic10 _ _ _ fact30 fact16 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic136 _ _ _ fact31 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h71 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h72 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact370 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact35 : ContractibleSpace (sp3) :=
  propLogic68 _ _ _ fact34 Shared01.fact357 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic108 _ _ _ Shared01.fact369 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(CompactSpace (sp3)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic67 _ _ _ Shared01.fact352 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ¬(LocallyCompactSpace (sp3)) :=
  have _h83 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h84 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact371 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(SigmaCompactSpace (sp3)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic67 _ _ _ Shared01.fact351 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact41 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  have _h94 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact42 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic107 _ _ _ fact41 Shared01.fact373 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ _ fact1 fact26 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic69 _ _ _ fact43 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact45 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h103 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h104 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic67 _ _ _ Shared01.fact378 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic137 _ _ _ fact45 fact42 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact48 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact49 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact50 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact51 : SecondCountableTopology (sp3) :=
  propLogic1 _ _ _ fact50 Shared01.fact361 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact24 fact40 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic1 _ _ _ fact52 Shared01.fact353 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : BaireSpace (sp3) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic96 _ _ _ _ _ fact2 fact51 fact54 fact46 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h128 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h129 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic136 _ _ _ fact57 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h133 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h132 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h133
  exact h132
private theorem fact60 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h134 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h135 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic138 _ _ _ _ _ fact30 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h138 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h139 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic135 _ _ _ fact14 Shared01.fact377 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h142 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h143 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact368 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h146 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h147 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact367 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h150 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h151 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact363 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h154 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h155 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic108 _ _ _ Shared01.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact67 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic1 _ _ _ fact66 Shared01.fact360 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : PreconnectedSpace (sp5) :=
  propLogic33 _ _ _ Shared02.fact124 Shared01.fact359 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic33 _ _ _ Shared02.fact147 Shared01.fact358 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : LocallyConnectedSpace (sp5) :=
  propLogic33 _ _ _ Shared02.fact143 Shared01.fact372 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty ℝ := by
  have h170 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h172 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h171 : Nonempty ℝ := condition71
  let : Nonempty ℝ := h171
  have h173 : Nonempty (Set.Ico (0 : ℝ) 1) := condition72
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h173
  have h169 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h169
private theorem fact74 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h174 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  propLogic7 _ _ Shared02.fact131 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact75 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic151 _ _ _ fact74 Shared01.fact376 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact76 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h180 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h181 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact166 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact78 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h184 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h185 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact165 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact79 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h188 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h189 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact168 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h192 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h193 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact171 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h196 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h197 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact155 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact82 : ¬(DiscreteTopology (sp5)) :=
  have _h200 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic42 _ _ Shared02.fact130 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact83 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h203 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h204 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ Shared02.fact150 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact84 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h207 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h208 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ Shared02.fact132 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact85 : ContractibleSpace (sp5) :=
  propLogic63 _ _ _ Shared02.fact125 Shared01.fact357 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact86 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic54 _ _ _ Shared02.fact131 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact87 : ¬(CompactSpace (sp5)) :=
  have _h215 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h216 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic38 _ _ _ Shared02.fact112 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact88 : ¬(LocallyCompactSpace (sp5)) :=
  have _h219 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h220 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic35 _ _ _ Shared01.fact371 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact89 : ¬(SigmaCompactSpace (sp5)) :=
  have _h223 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h224 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic48 _ _ _ Shared01.fact351 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact90 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact146 Shared01.fact373 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact91 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic38 _ _ _ Shared02.fact138 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact92 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  have _h232 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h233 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic48 _ _ _ Shared01.fact378 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic137 _ _ _ fact92 fact90 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp5)) (h2 := h2))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact95 : SecondCountableTopology (sp5) :=
  propLogic33 _ _ _ Shared02.fact160 Shared01.fact361 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact96 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic33 _ _ _ Shared02.fact118 Shared01.fact353 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact97 : BaireSpace (sp5) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp5)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic96 _ _ _ _ _ fact68 fact95 fact97 fact93 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h249 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h250 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ Shared02.fact153 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact101 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h254 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h255 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic151 _ _ _ Shared02.fact166 Shared01.fact377 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h257 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h252 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact95 fact101 h257
  exact h252
private theorem fact103 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h259 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h260 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ Shared02.fact126 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact104 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h263 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h264 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic35 _ _ _ Shared01.fact367 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact105 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h267 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h268 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic35 _ _ _ Shared01.fact363 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h271 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition73
  have _h272 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic35 _ _ _ Shared01.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic33 _ _ _ Shared02.fact163 Shared01.fact360 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nonempty (ℕ → ℝ) := by
  have h277 : Nonempty (ℕ → ℝ) := inferInstance
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty unitInterval := by
  have h280 : Nonempty unitInterval := inferInstance
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h281 : Nonempty unitInterval := condition109
  let : Nonempty unitInterval := h281
  have h279 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h279
private theorem fact111 : ¬(PreconnectedSpace (sp7)) :=
  have _h278 : Nonempty (ℕ → ℝ) := condition108
  have _h282 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h285 : Nonempty (ℕ → ℝ) := condition108
  have _h286 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact113 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact314 Shared01.fact226 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact114 : LocallyConnectedSpace (sp7) :=
  propLogic63 _ _ _ Shared00.fact450 fact113 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact115 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact116 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic38 _ _ _ Shared00.fact445 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact117 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact118 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact292 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact118 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact120 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact353 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact121 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact120 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact122 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact358 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact123 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact124 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact366 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact126 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact477 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic48 _ _ _ fact126 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact128 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact291 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact129 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ fact128 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact130 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact328 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact131 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ fact130 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact132 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact133 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact134 : ¬(CompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact435 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact135 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact449 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact136 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact456 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic183 _ _ _ Shared01.fact229 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact138 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ fact137 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact139 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic184 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact140 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic65 _ _ _ fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact141 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact471 Shared03.fact408 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact142 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h347 : Nonempty (ℕ → ℝ) := condition108
  have _h348 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic185 _ _ _ _ _ Shared00.fact449 fact141 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact144 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact343 Shared03.fact417 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic186 _ _ _ _ _ _ _ _ _ _ Shared00.fact455 fact144 Shared00.fact446 fact141 fact145 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic187 _ _ _ Shared01.fact230 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic35 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact150 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact275 Shared03.fact392 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact151 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h365 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic188 _ _ _ _ _ Shared00.fact438 Shared00.fact448 fact150 Shared00.fact435 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic38 _ _ _ Shared00.fact444 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact153 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact442 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact154 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact441 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact155 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact440 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact156 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared00.fact461 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact277 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic63 _ _ _ Shared00.fact437 fact157 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic63 _ _ _ Shared00.fact455 fact144 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h385 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h385
private theorem fact161 : ¬(PreconnectedSpace (sp2)) :=
  have _h384 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h386 : Nonempty TopologyByExample.RationalTangentDisc := condition160
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h389 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h390 : Nonempty TopologyByExample.RationalTangentDisc := condition160
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : LocallyConnectedSpace (sp2) :=
  propLogic68 _ _ _ fact113 Shared03.fact318 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact165 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic67 _ _ _ Shared00.fact363 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact167 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic69 _ _ _ fact118 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic69 _ _ _ fact120 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic69 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic69 _ _ _ fact126 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(DiscreteTopology (sp2)) :=
  propLogic69 _ _ _ fact128 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic69 _ _ _ fact130 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact175 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact176 : ¬(CompactSpace (sp2)) :=
  propLogic67 _ _ _ Shared03.fact270 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic67 _ _ _ Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact478 Shared03.fact421 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact179 : SigmaCompactSpace (sp2) :=
  propLogic68 _ _ _ fact178 Shared03.fact347 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact137 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic189 _ _ _ fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h431 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h432 : Nonempty TopologyByExample.RationalTangentDisc := condition160
  propLogic150 _ _ _ _ _ fact141 Shared03.fact311 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact184 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact336 Shared03.fact416 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact185 : SecondCountableTopology (sp2) :=
  propLogic68 _ _ _ fact184 Shared03.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact287 Shared02.fact354 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
private theorem fact187 : T2Space (sp2) :=
  propLogic68 _ _ _ fact186 Shared03.fact351 («conditional_rule.sum-t2» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ _ _ fact179 fact185 fact187 fact177 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact189 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact190 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic136 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic67 _ _ _ Shared00.fact360 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h453 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h450 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact185 fact191 h453
  exact h450
private theorem fact193 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact358 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact194 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact467 Shared01.fact221 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact195 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic68 _ _ _ fact194 Shared00.fact361 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact463 Shared01.fact219 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact197 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic68 _ _ _ fact196 Shared00.fact357 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact479 Shared01.fact232 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic68 _ _ _ fact198 Shared00.fact387 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic68 _ _ _ fact157 Shared03.fact279 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic68 _ _ _ fact144 Shared03.fact340 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty (ℕ → Bool) := by
  have h474 : Nonempty (ℕ → Bool) := inferInstance
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty TopologyByExample.CombSpace := by
  have h476 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty (sp9) := by
  have h475 : Nonempty (ℕ → Bool) := condition202
  let : Nonempty (ℕ → Bool) := h475
  have h477 : Nonempty TopologyByExample.CombSpace := condition203
  let : Nonempty TopologyByExample.CombSpace := h477
  have h473 : Nonempty (sp9) := inferInstance
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty (ℕ → ℕ) := by
  have h479 : Nonempty (ℕ → ℕ) := inferInstance
  exact h479
private theorem fact206 : ¬(PreconnectedSpace (sp6)) :=
  have _h478 : Nonempty (sp9) := condition204
  have _h480 : Nonempty (ℕ → ℕ) := condition205
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact207 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h483 : Nonempty (sp9) := condition204
  have _h484 : Nonempty (ℕ → ℕ) := condition205
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact208 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact209 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact210 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic69 _ _ _ Shared00.fact255 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact211 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact289 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact213 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact284 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact214 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact291 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact296 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact50 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact217 : ¬(DiscreteTopology (sp6)) :=
  propLogic67 _ _ _ Shared02.fact27 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact218 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic69 _ _ _ Shared00.fact276 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact219 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact220 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact221 : ¬(CompactSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact222 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-compact» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact223 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact224 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic52 _ _ _ Shared02.fact379 Shared03.fact35 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact226 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic107 _ _ _ Shared00.fact256 Shared02.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact227 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h525 : Nonempty (sp9) := condition204
  have _h526 : Nonempty (ℕ → ℕ) := condition205
  propLogic190 _ _ _ _ _ Shared00.fact284 Shared02.fact39 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact228 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact227 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact229 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared00.fact281 Shared02.fact53 Shared00.fact263 Shared02.fact41 Shared00.fact221 («conditional_rule.sum-lc-nlc-symmetry» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact230 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact231 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic108 _ _ _ Shared02.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact232 : SecondCountableTopology (sp6) :=
  propLogic68 _ _ _ Shared00.fact279 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact233 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic69 _ _ _ Shared00.fact240 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h541 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h536 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact232 fact233 h541
  exact h536
private theorem fact235 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact235 Shared02.fact26 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact236 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact241 Shared02.fact32 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact237 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact232 Shared02.fact21 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact292 Shared02.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact205 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact240 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic68 _ _ _ Shared00.fact281 Shared02.fact53 («conditional_rule.sum-separable» (X := (sp9)) (Y := (ℕ → ℕ)))
private theorem fact241 : ¬(PreconnectedSpace (sp10)) :=
  have _h555 : Nonempty TopologyByExample.CombSpace := condition203
  have _h556 : Nonempty (ℕ → ℕ) := condition205
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact242 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h559 : Nonempty TopologyByExample.CombSpace := condition203
  have _h560 : Nonempty (ℕ → ℕ) := condition205
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact243 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic67 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact244 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact245 : T1Space (sp10) :=
  propLogic68 _ _ _ Shared03.fact17 Shared02.fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic19 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact248 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact37 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact43 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic67 _ _ _ Shared02.fact50 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact252 : ¬(DiscreteTopology (sp10)) :=
  propLogic67 _ _ _ Shared02.fact27 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact254 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic68 _ _ _ Shared03.fact18 Shared02.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact256 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact241 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact257 : ¬(CompactSpace (sp10)) :=
  propLogic67 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact258 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic67 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact259 : ¬(SigmaCompactSpace (sp10)) :=
  propLogic67 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact260 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic107 _ _ _ Shared03.fact28 Shared02.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h601 : Nonempty TopologyByExample.CombSpace := condition203
  have _h602 : Nonempty (ℕ → ℕ) := condition205
  propLogic190 _ _ _ _ _ Shared03.fact37 Shared02.fact39 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact264 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared02.fact53 Shared03.fact32 Shared02.fact41 Shared03.fact13 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact265 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic108 _ _ _ Shared02.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact267 : SecondCountableTopology (sp10) :=
  propLogic68 _ _ _ Shared03.fact10 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact268 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h617 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h612 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact267 fact268 h617
  exact h612
private theorem fact270 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact19 Shared02.fact26 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact271 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact20 Shared02.fact32 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact272 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact21 Shared02.fact21 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact273 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact44 Shared02.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact4 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact275 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic68 _ _ _ Shared03.fact41 Shared02.fact53 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact276 : ¬(PreconnectedSpace (sp9)) :=
  have _h631 : Nonempty (ℕ → Bool) := condition202
  have _h632 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic38 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact277 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h635 : Nonempty (ℕ → Bool) := condition202
  have _h636 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic38 _ _ _ Shared01.fact46 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact278 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic151 _ _ _ Shared01.fact65 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact280 : ¬(ContractibleSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact281 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic54 _ _ _ Shared01.fact26 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact282 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h647 : Nonempty (ℕ → Bool) := condition202
  have _h648 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact395 Shared03.fact6 Shared03.fact11 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact283 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact285 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h655 : Nonempty (ℕ → Bool) := condition202
  have _h656 : Nonempty TopologyByExample.CombSpace := condition203
  propLogic54 _ _ _ Shared02.fact383 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact286 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact287 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact288 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact289 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact290 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact291 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact292 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact293 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic16 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact294 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact296 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact297 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact298 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic9 _ _ _ fact286 fact297 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact299 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic12 _ _ _ fact290 fact298 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact300 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact301 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact302 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact303 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact304 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact305 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact306 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact307 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact308 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic1 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact309 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := by
  have h691 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := inferInstance
  exact h691
private theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  have _h692 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := condition310
  propLogic14 _ _ fact307 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact312 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact313 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact300 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact314 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic8 _ _ _ _ fact286 fact312 fact313 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact315 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact316 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact317 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact318 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic17 _ _ _ fact290 fact317 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact319 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic2 _ _ _ _ _ _ fact289 fact318 fact286 fact308 fact288 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact320 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact321 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h711 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h710 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact286 fact288 h711
  exact h710
private theorem fact323 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact324 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic4 _ _ _ _ _ fact309 fact306 fact312 fact302 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact325 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact326 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact327 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact328 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic13 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact329 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact325 fact328 fact306 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact330 : NormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic13 _ _ _ fact305 fact291 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic17 _ _ _ fact330 fact325 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact332 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace) :=
  propLogic12 _ _ _ Shared03.fact0 Shared03.fact27 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact332 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CombSpace)))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic6 _ _ Shared03.fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
private theorem fact335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition336 : Nonempty (sp6) := by
  have h738 : Nonempty (sp9) := condition204
  let : Nonempty (sp9) := h738
  have h737 : Nonempty (sp6) := inferInstance
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition337 : Nonempty Bool := by
  have h741 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h741
  have h740 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h741
    exact (inferInstance))
  exact h740
private theorem fact338 : ¬(PreconnectedSpace (sp4)) :=
  have _h739 : Nonempty (sp6) := condition336
  have _h742 : Nonempty Bool := condition337
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact339 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h745 : Nonempty (sp6) := condition336
  have _h746 : Nonempty Bool := condition337
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact340 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact208 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact342 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ fact210 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact342 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact344 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact212 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (Bool)))
private theorem fact345 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact213 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (Bool)))
private theorem fact346 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ fact214 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (Bool)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ fact215 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact348 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ fact216 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (Bool)))
private theorem fact349 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ fact217 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (Bool)))
private theorem fact350 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ fact218 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (Bool)))
private theorem fact351 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact352 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact338 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact353 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ fact221 («conditional_rule.sum-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact354 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ fact222 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact355 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic69 _ _ _ fact223 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact356 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared01.fact229 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (Bool)))
private theorem fact357 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic134 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (Bool)))
private theorem fact358 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h785 : Nonempty (sp6) := condition336
  have _h786 : Nonempty Bool := condition337
  propLogic163 _ _ _ fact208 Shared01.fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (Bool)))
private theorem fact359 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact360 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ fact240 Shared03.fact417 fact226 Shared03.fact395 fact229 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp6)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact362 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic108 _ _ _ Shared01.fact230 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (Bool)))
private theorem fact363 : SecondCountableTopology (sp4) :=
  propLogic68 _ _ _ fact232 Shared03.fact416 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ fact233 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h801 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h796 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact363 fact364 h801
  exact h796
private theorem fact366 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic68 _ _ _ fact235 Shared01.fact220 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (Bool)))
private theorem fact367 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ fact236 Shared01.fact221 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact368 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic68 _ _ _ fact237 Shared01.fact219 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact369 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ fact238 Shared01.fact232 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (Bool)))
private theorem fact370 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic68 _ _ _ fact239 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (Bool)))
private theorem fact371 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic68 _ _ _ fact240 Shared03.fact417 («conditional_rule.sum-separable» (X := (sp6)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty ℕ := by
  have h817 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h817
  have h816 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h817
    exact (inferInstance))
  exact h816
private theorem fact373 : ¬(PreconnectedSpace (sp11)) :=
  have _h815 : Nonempty TopologyByExample.CombSpace := condition203
  have _h818 : Nonempty ℕ := condition372
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact374 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h821 : Nonempty TopologyByExample.CombSpace := condition203
  have _h822 : Nonempty ℕ := condition372
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact375 : ¬(LocallyConnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact376 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp11)))
private theorem fact377 : T1Space (sp11) :=
  propLogic68 _ _ _ Shared03.fact17 Shared03.fact111 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact378 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact379 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic19 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp11)))
private theorem fact380 : ¬(TotallyDisconnectedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact37 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact381 : ¬(TotallySeparatedSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact43 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact383 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact40 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact384 : ¬(DiscreteTopology (sp11)) :=
  propLogic69 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact385 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact386 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  propLogic68 _ _ _ Shared03.fact18 Shared03.fact115 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact387 : ¬(ContractibleSpace (sp11)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp11)))
private theorem fact388 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic7 _ _ fact373 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp11)))
private theorem fact389 : ¬(CompactSpace (sp11)) :=
  propLogic67 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact390 : LocallyCompactSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact32 Shared03.fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact391 : SigmaCompactSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact14 Shared03.fact451 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact392 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact393 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic134 _ _ _ Shared03.fact433 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact394 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  have _h863 : Nonempty TopologyByExample.CombSpace := condition203
  have _h864 : Nonempty ℕ := condition372
  propLogic163 _ _ _ Shared03.fact24 Shared03.fact94 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact395 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact394 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact396 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared03.fact131 Shared03.fact28 Shared03.fact85 Shared03.fact13 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact397 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact395 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact398 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  propLogic136 _ _ _ Shared03.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact399 : SecondCountableTopology (sp11) :=
  propLogic68 _ _ _ Shared03.fact10 Shared03.fact436 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact400 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h879 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h874 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact399 fact400 h879
  exact h874
private theorem fact402 : TopologyByExample.DimAtMostOneSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact19 Shared03.fact103 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact403 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact20 Shared03.fact109 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact404 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact21 Shared03.fact100 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact405 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact44 Shared03.fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact4 Shared03.fact424 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact407 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic68 _ _ _ Shared03.fact41 Shared03.fact131 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact408 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem fact409 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact408 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact410 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem fact411 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact412 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact411 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact413 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem fact414 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact413 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact415 : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact414 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact416 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem fact417 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact418 : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact419 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact420 : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic15 _ _ _ fact419 fact415 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact421 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic16 _ _ _ fact418 fact414 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact422 : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact423 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact413 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact424 : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact425 : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact426 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact427 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic13 _ _ _ fact425 fact426 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact428 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h924 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h917 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic33 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact427 fact428 h924
    exact h917
private theorem fact430 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact431 : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact409 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact432 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic7 _ _ fact408 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact433 : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact434 : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact435 : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact433 fact434 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact436 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact437 : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic130 _ _ fact437 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact439 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic21 _ _ _ fact437 fact422 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact440 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact439 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact441 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic194 _ _ _ _ fact424 fact429 fact414 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact442 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact443 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic56 _ _ _ fact429 fact423 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)) (h2 := h2))
private theorem fact444 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact445 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact446 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h958 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h957 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic3 (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact428 h958
    exact h957
private theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic57 _ _ _ _ fact427 fact447 fact446 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact449 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic1 _ _ _ fact416 fact434 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact450 : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact451 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h965 : Nonempty unitInterval := condition109
  have _h966 : Nonempty Bool := condition337
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h969 : Nonempty unitInterval := condition109
  have _h970 : Nonempty Bool := condition337
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact453 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact451 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact454 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact364 Shared02.fact355 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact455 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic19 _ _ _ fact454 fact118 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact456 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact468 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact457 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact452 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact458 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic7 _ _ fact451 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact459 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h985 : Nonempty unitInterval := condition109
  have _h986 : Nonempty Bool := condition337
  propLogic165 _ _ _ _ _ Shared03.fact353 Shared02.fact394 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact460 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact459 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact461 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h993 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h992 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic195 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact275 Shared03.fact392 Shared03.fact460 Shared01.fact225 h993
    exact h992
private theorem fact463 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact335 Shared03.fact415 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact464 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic181 _ _ _ Shared03.fact466 Shared01.fact220 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact465 : PreconnectedSpace (sp12) :=
  propLogic133 _ _ Shared03.fact282 Shared03.fact282 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact466 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic133 _ _ Shared03.fact325 Shared03.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact467 : LocallyConnectedSpace (sp12) :=
  propLogic133 _ _ Shared03.fact314 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact468 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic196 _ _ Shared03.fact299 Shared03.fact299 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact469 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic7 _ _ fact468 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp12)))
private theorem fact470 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  have _h1009 : Nonempty unitInterval := condition109
  have _h1010 : Nonempty unitInterval := condition109
  propLogic119 _ _ Shared03.fact292 («conditional_rule.product-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact471 : ¬(TotallyDisconnectedSpace (sp12)) :=
  have _h1013 : Nonempty unitInterval := condition109
  have _h1014 : Nonempty unitInterval := condition109
  propLogic119 _ _ Shared03.fact353 («conditional_rule.product-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact472 : ¬(TotallySeparatedSpace (sp12)) :=
  have _h1017 : Nonempty unitInterval := condition109
  have _h1018 : Nonempty unitInterval := condition109
  propLogic119 _ _ Shared03.fact358 («conditional_rule.product-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h1021 : Nonempty unitInterval := condition109
  have _h1022 : Nonempty unitInterval := condition109
  propLogic119 _ _ Shared03.fact366 («conditional_rule.product-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact474 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  have _h1025 : Nonempty unitInterval := condition109
  have _h1026 : Nonempty unitInterval := condition109
  propLogic119 _ _ Shared03.fact477 («conditional_rule.product-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact475 : ¬(DiscreteTopology (sp12)) :=
  have _h1029 : Nonempty unitInterval := condition109
  propLogic30 _ _ Shared03.fact291 («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact476 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  have _h1032 : Nonempty unitInterval := condition109
  have _h1033 : Nonempty unitInterval := condition109
  propLogic197 _ _ Shared03.fact328 («conditional_rule.product-punctiform-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact477 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact478 : RegularSpace unitInterval :=
  propLogic0 _ _ Shared03.fact274 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact479 : BaireSpace unitInterval :=
  propLogic1 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact480 : ¬(TopologyByExample.HasCountableDispersionSet (sp12)) :=
  have _h1042 : Nonempty unitInterval := condition109
  have _h1043 : Nonempty unitInterval := condition109
  propLogic198 _ _ _ _ _ _ _ fact479 Shared03.fact364 Shared03.fact469 Shared03.fact353 («conditional_rule.product-cds-polish-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact481 : ContractibleSpace (sp12) :=
  propLogic120 _ _ Shared03.fact462 Shared03.fact462 («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact482 : TopologyByExample.FixedPointProperty (sp12) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem fact483 : CompactSpace (sp12) :=
  propLogic133 _ _ Shared03.fact275 Shared03.fact275 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact484 : LocallyCompactSpace (sp12) :=
  propLogic133 _ _ Shared03.fact471 Shared03.fact471 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact485 : SigmaCompactSpace (sp12) :=
  propLogic133 _ _ Shared03.fact478 Shared03.fact478 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact486 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic121 _ _ Shared03.fact474 Shared03.fact474 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact487 : ¬(TopologyByExample.HasIsolatedPoint (sp12)) :=
  propLogic119 _ _ Shared03.fact469 («conditional_rule.product-has-isolated-point» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact488 : ¬(TopologyByExample.HomogeneousSpace (sp12)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem fact489 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic6 _ _ fact488 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact490 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic133 _ _ Shared03.fact277 Shared03.fact277 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact491 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic133 _ _ Shared03.fact343 Shared03.fact343 (fun _ _ ↦ «conditional_rule.product-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact492 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  propLogic172 _ _ _ _ _ _ fact490 fact491 fact465 fact484 fact489 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (sp12)))
private theorem fact493 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic6 _ _ fact489 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact494 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  have _h1068 : Nonempty unitInterval := condition109
  have _h1069 : Nonempty unitInterval := condition109
  propLogic197 _ _ Shared03.fact476 («conditional_rule.product-rigid-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact495 : SecondCountableTopology (sp12) :=
  propLogic133 _ _ Shared03.fact336 Shared03.fact336 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact496 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  have _h1075 : Nonempty unitInterval := condition109
  have _h1076 : Nonempty unitInterval := condition109
  propLogic196 _ _ Shared03.fact292 Shared03.fact292 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h1078 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h1071 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact495 fact496 h1078
  exact h1071
private theorem fact498 : ¬(TopologyByExample.DimAtMostOneSpace (sp12)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem fact499 : TopologyByExample.CWComplexSpace (sp12) :=
  propLogic199 _ _ _ Shared03.fact313 Shared03.fact313 Shared03.fact471 («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact500 : TopologyByExample.FiniteDimensionalSpace (sp12) :=
  propLogic17 _ _ _ fact499 fact483 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (sp12)))
private theorem fact501 : TopologyByExample.CountableDimensionalSpace (sp12) :=
  propLogic133 _ _ Shared03.fact463 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact502 : NormalSpace (sp12) :=
  propLogic200 _ _ _ _ _ _ Shared03.fact275 fact478 Shared03.fact336 Shared03.fact472 Shared03.fact465 («conditional_rule.product-normal-compact-regular-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact503 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12) :=
  propLogic17 _ _ _ fact502 fact500 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp12)))
private theorem fact504 : ¬(PreconnectedSpace (sp8)) :=
  have _h1090 : Nonempty ℝ := condition71
  have _h1091 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact505 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h1094 : Nonempty ℝ := condition71
  have _h1095 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact506 : LocallyConnectedSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact253 fact113 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact507 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact504 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact508 : T1Space (sp8) :=
  propLogic63 _ _ _ Shared02.fact490 fact454 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact509 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic48 _ _ _ fact118 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact510 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic19 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact511 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic48 _ _ _ fact120 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact512 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic48 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact513 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic48 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact514 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic48 _ _ _ fact126 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact515 : ¬(DiscreteTopology (sp8)) :=
  propLogic48 _ _ _ fact128 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact516 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic48 _ _ _ fact130 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact517 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic63 _ _ _ Shared02.fact472 fact456 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact518 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact505 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact519 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact504 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact520 : ¬(CompactSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact460 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact521 : LocallyCompactSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact481 fact141 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact522 : SigmaCompactSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact266 fact178 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact523 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic48 _ _ _ fact137 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact524 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic65 _ _ _ fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact525 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic201 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 fact139 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact526 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact525 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact527 : SecondCountableTopology (sp8) :=
  propLogic63 _ _ _ Shared03.fact258 fact184 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact528 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic182 _ _ _ Shared03.fact475 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (Bool)))
private theorem fact529 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic48 _ _ _ fact528 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact530 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic105 _ _ _ fact527 fact529 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp8)))
private theorem fact531 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact526 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact532 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic35 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact533 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h1152 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  propLogic188 _ _ _ _ _ Shared03.fact245 Shared03.fact243 fact150 Shared02.fact460 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact534 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic63 _ _ _ Shared03.fact235 fact463 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact535 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact466 fact464 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact536 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact470 fact194 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact537 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact236 fact196 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact538 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact499 fact198 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact539 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact233 fact157 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact540 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic63 _ _ _ Shared03.fact263 fact144 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition541 : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h1170 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h1170
private theorem fact542 : ¬(PreconnectedSpace (sp0)) :=
  have _h1169 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1171 : Nonempty TopologyByExample.CountableErdosStar.Space := condition541
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact543 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1174 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1175 : Nonempty TopologyByExample.CountableErdosStar.Space := condition541
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact544 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact236 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact545 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact546 : T1Space (sp0) :=
  propLogic63 _ _ _ fact454 Shared02.fact208 («conditional_rule.sum-t1» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact547 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic38 _ _ _ fact118 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact548 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic19 _ _ _ fact546 fact547 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp0)))
private theorem fact549 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic38 _ _ _ fact120 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact550 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic38 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact552 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact553 : ¬(DiscreteTopology (sp0)) :=
  propLogic38 _ _ _ fact128 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact554 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic38 _ _ _ fact130 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact555 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic63 _ _ _ fact456 Shared02.fact209 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact556 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact543 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact557 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact542 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact558 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact559 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact235 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact560 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact212 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact561 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic38 _ _ _ fact137 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact562 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic118 _ _ _ fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact563 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1216 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1217 : Nonempty TopologyByExample.CountableErdosStar.Space := condition541
  propLogic202 _ _ _ fact113 Shared02.fact236 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact564 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact563 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact565 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic203 _ _ _ _ _ _ _ _ _ _ fact144 Shared02.fact225 fact141 Shared02.fact238 fact145 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact566 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact567 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic54 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact568 : SecondCountableTopology (sp0) :=
  propLogic63 _ _ _ fact184 Shared02.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact569 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic48 _ _ _ Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1232 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1227 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact568 fact569 h1232
  exact h1227
private theorem fact571 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact211 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact572 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared02.fact210 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact573 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic63 _ _ _ fact196 Shared02.fact224 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact574 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic63 _ _ _ fact198 Shared02.fact244 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact575 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic63 _ _ _ fact157 Shared02.fact204 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact576 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic63 _ _ _ fact144 Shared02.fact225 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition577 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h1247 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h1247
private theorem fact578 : ¬(PreconnectedSpace (sp1)) :=
  have _h1246 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1248 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition577
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact579 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1251 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1252 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition577
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact580 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact262 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact581 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact578 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact582 : T1Space (sp1) :=
  propLogic63 _ _ _ fact454 Shared01.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact583 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic38 _ _ _ fact118 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact584 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic19 _ _ _ fact582 fact583 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact585 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic38 _ _ _ fact120 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact586 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic38 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact587 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ fact124 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact588 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact589 : ¬(DiscreteTopology (sp1)) :=
  propLogic38 _ _ _ fact128 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact590 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic38 _ _ _ fact130 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact591 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic63 _ _ _ fact456 Shared01.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact592 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact579 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact593 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact578 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact594 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact595 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact596 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact270 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact597 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ fact137 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact598 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic118 _ _ _ fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact599 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1293 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition110
  have _h1294 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition577
  propLogic202 _ _ _ fact113 Shared01.fact262 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact600 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact599 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact601 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic203 _ _ _ _ _ _ _ _ _ _ fact144 Shared01.fact246 fact141 Shared01.fact266 fact145 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact602 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact600 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact603 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic54 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact604 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ _ fact184 Shared01.fact247 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact605 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ Shared01.fact254 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1309 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1304 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact604 fact605 h1309
  exact h1304
private theorem fact607 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact239 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact608 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact194 Shared01.fact251 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact609 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact196 Shared01.fact253 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact610 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact198 Shared01.fact274 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact611 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ fact157 Shared01.fact233 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact612 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ fact144 Shared01.fact246 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact2, fact5, fact9, fact12, fact13, fact15, fact17, fact19, fact23, fact28, fact29, fact32, fact33, fact35, fact36, fact37, fact38, fact39, fact42, fact44, fact46, fact47, fact55, fact56, fact58, fact60, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact2) (dec_true fact5) (dec_false fact9) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact23) (dec_false fact28) (dec_false fact29) (dec_false fact32) (dec_false fact33) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact53, fact67⟩, realises7⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact68, fact69, fact70, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact93, fact94, fact98, fact99, fact100, fact102, fact101, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact96, fact107⟩, realises8⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact111, fact112, fact114, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact116, fact132, fact133, fact134, fact135, fact136, fact138, fact140, fact142, fact143, fact146, fact147, fact149, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact111) (dec_false fact112) (dec_true fact114) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact116) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact138) (dec_true fact140) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact158, fact159⟩, realises24⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact161, fact162, fact163, fact164, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact165, fact174, fact175, fact176, fact177, fact179, fact180, fact181, fact182, fact183, fact188, fact189, fact190, fact192, fact191, fact193, fact195, fact197, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact165) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact191) (dec_false fact193) (dec_true fact195) (dec_true fact197) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact200, fact201⟩, realises81⟩
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨fact206, fact207, fact208, fact209, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact210, fact219, fact220, fact221, fact222, fact223, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact234, fact233, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact210) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact234) (dec_false fact233) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact239, fact240⟩, realises102⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨fact241, fact242, fact243, fact244, fact247, fact246, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact269, fact268, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact247) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact269) (dec_false fact268) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact274, fact275⟩, realises104⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact276, fact277, Shared00.fact266, fact278, fact279, Shared00.fact289, Shared00.fact284, Shared00.fact291, Shared00.fact296, Shared00.fact278, Shared00.fact238, Shared00.fact276, Shared00.fact255, fact280, fact281, Shared00.fact198, Shared00.fact263, Shared00.fact283, fact224, Shared00.fact256, fact282, fact283, Shared00.fact221, fact284, fact285, Shared00.fact258, Shared00.fact240, Shared00.fact235, Shared00.fact241, Shared00.fact232, Shared00.fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact276) (dec_false fact277) (dec_false Shared00.fact266) (dec_false fact278) (dec_false fact279) (dec_false Shared00.fact289) (dec_false Shared00.fact284) (dec_false Shared00.fact291) (dec_false Shared00.fact296) (dec_false Shared00.fact278) (dec_false Shared00.fact238) (dec_false Shared00.fact276) (dec_false Shared00.fact255) (dec_false fact280) (dec_false fact281) (dec_true Shared00.fact198) (dec_true Shared00.fact263) (dec_true Shared00.fact283) (dec_false fact224) (dec_false Shared00.fact256) (dec_false fact282) (dec_false fact283) (dec_false Shared00.fact221) (dec_false fact284) (dec_false fact285) (dec_false Shared00.fact258) (dec_false Shared00.fact240) (dec_true Shared00.fact235) (dec_true Shared00.fact241) (dec_true Shared00.fact232) (dec_true Shared00.fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared00.fact205, Shared00.fact281⟩, realises115⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact286, fact287, fact288, fact293, fact294, fact292, fact295, fact296, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact308, fact309, fact311, fact314, fact315, fact316, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact329, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact293) (dec_false fact294) (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_true fact308) (dec_true fact309) (dec_false fact311) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_true fact325) (dec_true fact329) (dec_true fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact289, fact318⟩, realises122⟩
-- 1100000000001111110000000001111: comb-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (PreconnectedSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace) ∧ (¬(LocallyConnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CombSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace)) ∧ (¬(DiscreteTopology TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace) ∧ (ContractibleSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CombSpace) ∧ (CompactSpace TopologyByExample.CombSpace) ∧ (LocallyCompactSpace TopologyByExample.CombSpace) ∧ (SigmaCompactSpace TopologyByExample.CombSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace) := ⟨Shared03.fact6, Shared03.fact36, Shared03.fact24, fact332, fact333, Shared03.fact42, Shared03.fact37, Shared03.fact43, Shared03.fact45, Shared03.fact40, Shared03.fact25, Shared03.fact38, Shared03.fact18, Shared03.fact7, Shared03.fact5, Shared03.fact1, Shared03.fact32, Shared03.fact14, Shared03.fact35, Shared03.fact28, Shared03.fact11, fact334, Shared03.fact13, fact335, Shared03.fact39, Shared03.fact31, Shared03.fact26, Shared03.fact19, Shared03.fact20, Shared03.fact21, Shared03.fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.CombSpace) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared03.fact6) (dec_true Shared03.fact36) (dec_false Shared03.fact24) (dec_false fact332) (dec_false fact333) (dec_false Shared03.fact42) (dec_false Shared03.fact37) (dec_false Shared03.fact43) (dec_false Shared03.fact45) (dec_false Shared03.fact40) (dec_false Shared03.fact25) (dec_false Shared03.fact38) (dec_true Shared03.fact18) (dec_true Shared03.fact7) (dec_true Shared03.fact5) (dec_true Shared03.fact1) (dec_true Shared03.fact32) (dec_true Shared03.fact14) (dec_false Shared03.fact35) (dec_false Shared03.fact28) (dec_false Shared03.fact11) (dec_false fact334) (dec_false Shared03.fact13) (dec_false fact335) (dec_false Shared03.fact39) (dec_false Shared03.fact31) (dec_false Shared03.fact26) (dec_true Shared03.fact19) (dec_true Shared03.fact20) (dec_true Shared03.fact21) (dec_true Shared03.fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CombSpace), inferInstance, ⟨Shared03.fact4, Shared03.fact41⟩, realises124⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact338, fact339, fact340, fact341, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact342, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact365, fact364, fact366, fact367, fact368, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact342) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact365) (dec_false fact364) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact370, fact371⟩, realises126⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact373, fact374, fact375, fact376, fact379, fact378, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact401, fact400, fact402, fact403, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact379) (dec_false fact378) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact401) (dec_false fact400) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact406, fact407⟩, realises136⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact420, fact421, fact422, fact423, fact430, fact431, fact432, fact424, fact435, fact436, fact438, fact437, fact439, fact440, fact441, fact442, fact443, fact428, fact429, fact444, fact445, fact446, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_true fact424) (dec_true fact435) (dec_true fact436) (dec_false fact438) (dec_true fact437) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact428) (dec_true fact429) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨fact449, fact450⟩, realises172⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact451, fact452, fact113, fact453, fact455, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact456, fact457, fact458, fact150, fact141, fact178, fact137, fact139, fact459, fact460, fact145, fact461, fact148, fact462, fact463, fact464, fact194, fact196, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact451) (dec_false fact452) (dec_true fact113) (dec_false fact453) (dec_false fact455) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_true fact150) (dec_true fact141) (dec_true fact178) (dec_false fact137) (dec_true fact139) (dec_false fact459) (dec_false fact460) (dec_false fact145) (dec_false fact461) (dec_false fact148) (dec_true fact462) (dec_true fact463) (dec_true fact464) (dec_true fact194) (dec_true fact196) (dec_true fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact157, fact144⟩, realises173⟩
-- 1110000000000111110000000000111: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (PreconnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (unitInterval × unitInterval)) ∧ (LocallyConnectedSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval × unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval × unitInterval))) ∧ (¬(DiscreteTopology (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (unitInterval × unitInterval))) ∧ (ContractibleSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (CompactSpace (unitInterval × unitInterval)) ∧ (LocallyCompactSpace (unitInterval × unitInterval)) ∧ (SigmaCompactSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval × unitInterval))) ∧ (¬(∃ o : LinearOrder (unitInterval × unitInterval), @OrderTopology (unitInterval × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval × unitInterval)) := ⟨fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact492, fact493, fact494, fact497, fact496, fact498, fact500, fact501, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  Core.mk_realises 1879302151 (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact480) (dec_true fact481) (dec_true fact482) (dec_true fact483) (dec_true fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact497) (dec_false fact496) (dec_false fact498) (dec_true fact500) (dec_true fact501) (dec_true fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  ⟨(unitInterval × unitInterval), inferInstance, ⟨fact490, fact491⟩, realises192⟩
-- 0010000000001000110100000011111: sum(real-line, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) := ⟨fact504, fact505, fact506, fact507, fact510, fact509, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  Core.mk_realises 2081099780 (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact510) (dec_false fact509) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_true fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_true fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact539, fact540⟩, realises213⟩
-- 0000000000001000000100000000011: sum(closed-interval-two-points, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨fact542, fact543, fact544, fact545, fact548, fact547, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact570, fact569, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1611141120 : Nat).testBit i.val) :=
  Core.mk_realises 1611141120 (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact548) (dec_false fact547) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact570) (dec_false fact569) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611141120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact575, fact576⟩, realises244⟩
-- 0000000000001000000100000000111: sum(closed-interval-two-points, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness245 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact578, fact579, fact580, fact581, fact584, fact583, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact606, fact605, fact607, fact608, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises245 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879576576 : Nat).testBit i.val) :=
  Core.mk_realises 1879576576 (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact584) (dec_false fact583) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact606) (dec_false fact605) (dec_false fact607) (dec_true fact608) (dec_true fact609) (dec_true fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879576576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact611, fact612⟩, realises245⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
