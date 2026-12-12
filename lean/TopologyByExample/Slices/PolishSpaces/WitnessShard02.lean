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
import TopologyByExample.Theorems.LocalOrder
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
  propLogic29 _ _ _ fact1 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic29 _ _ _ fact4 Shared03.fact268 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic43 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic119 _ _ _ fact11 Shared03.fact291 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic43 _ _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic43 _ _ _ fact16 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic43 _ _ _ fact18 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact1 fact21 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h48 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic43 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact25 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact26 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic26 _ _ _ fact26 fact16 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic43 _ _ _ fact27 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(DiscreteTopology (sp2)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic72 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact31 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic11 _ _ _ fact30 fact16 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact31 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact34 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact35 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic29 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic30 _ _ _ _ fact1 fact26 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact37 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ _ _ fact35 fact26 fact36 Shared03.fact296 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact39 : ContractibleSpace (sp2) :=
  propLogic41 _ _ _ fact38 Shared03.fact267 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic49 _ _ _ Shared03.fact285 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(CompactSpace (sp2)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h88 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic42 _ _ _ Shared03.fact262 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(LocallyCompactSpace (sp2)) :=
  have _h91 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h92 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ Shared03.fact287 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(SigmaCompactSpace (sp2)) :=
  have _h95 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h96 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic42 _ _ _ Shared03.fact261 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  have _h102 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  propLogic17 _ _ fact44 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic46 _ _ _ fact45 Shared03.fact289 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic43 _ _ _ fact36 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h109 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h110 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic42 _ _ _ Shared03.fact298 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic122 _ _ _ fact48 fact46 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact51 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact52 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : SecondCountableTopology (sp2) :=
  propLogic29 _ _ _ fact52 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic29 _ _ _ fact24 fact44 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic29 _ _ _ fact54 Shared03.fact263 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact56 : BaireSpace (sp2) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic123 _ _ _ _ _ fact2 fact53 fact56 fact49 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact60 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h130 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h131 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact59 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h135 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h134 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic37 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h135
  exact h134
private theorem fact62 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h136 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h137 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic124 _ _ _ _ _ fact30 fact61 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h140 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h141 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic119 _ _ _ fact14 Shared03.fact292 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h144 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h145 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ Shared03.fact281 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h148 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h149 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ Shared03.fact280 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h152 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h153 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ Shared03.fact276 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h156 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h157 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic49 _ _ _ Shared03.fact275 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic29 _ _ _ fact68 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact160 Shared00.fact161 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact71 : PreconnectedSpace (sp3) :=
  propLogic53 _ _ _ fact70 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact72 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact159 Shared00.fact160 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic53 _ _ _ fact72 Shared03.fact268 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact74 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact176 Shared00.fact174 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact75 : LocallyConnectedSpace (sp3) :=
  propLogic53 _ _ _ fact74 Shared03.fact288 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact76 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty ℝ := by
  have h178 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h180 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h179 : Nonempty ℝ := condition77
  let : Nonempty ℝ := h179
  have h181 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h181
  have h177 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h177
private theorem fact80 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h182 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic78 _ _ _ fact80 Shared03.fact291 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h189 : Nonempty ℝ := condition77
  have _h190 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact176 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h192 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h193 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact83 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h197 : Nonempty ℝ := condition77
  have _h198 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact183 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h200 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h201 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact85 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact87 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h205 : Nonempty ℝ := condition77
  have _h206 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact184 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact88 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h208 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h209 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact87 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact89 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h213 : Nonempty ℝ := condition77
  have _h214 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact185 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h216 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h217 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact89 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h221 : Nonempty ℝ := condition77
  have _h222 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact179 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h224 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h225 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact91 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact93 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h229 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic13 _ _ Shared02.fact163 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact94 : ¬(DiscreteTopology (sp3)) :=
  have _h231 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic72 _ _ fact93 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h235 : Nonempty ℝ := condition77
  have _h236 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared00.fact177 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h238 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h239 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic74 _ _ _ fact95 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact97 : BaireSpace ℝ :=
  propLogic0 _ _ Shared02.fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
private theorem fact98 : TopologyByExample.KCSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared00.fact166 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact99 : TopologyByExample.WellFilteredSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact100 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  have _h249 : Nonempty ℝ := condition77
  have _h250 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic164 _ _ _ _ _ _ _ fact97 Shared00.fact173 fact99 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact101 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact272 Shared00.fact167 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic162 _ _ _ Shared00.fact170 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact103 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h256 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h257 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ _ _ fact100 fact101 fact102 Shared03.fact296 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact104 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact105 : ContractibleSpace (sp3) :=
  propLogic51 _ _ _ fact104 Shared03.fact267 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic74 _ _ _ fact76 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h265 : Nonempty ℝ := condition77
  have _h266 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic162 _ _ _ Shared00.fact155 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(CompactSpace (sp3)) :=
  have _h268 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h269 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic54 _ _ _ fact107 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(LocallyCompactSpace (sp3)) :=
  have _h272 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h273 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic75 _ _ _ Shared03.fact287 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact110 : ¬(SigmaCompactSpace (sp3)) :=
  have _h276 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h277 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic50 _ _ _ Shared03.fact261 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic165 _ _ _ Shared02.fact185 Shared00.fact175 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic57 _ _ _ fact111 Shared03.fact289 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic54 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact114 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h287 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h288 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic50 _ _ _ Shared03.fact298 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic122 _ _ _ fact114 fact112 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact117 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact181 Shared00.fact180 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact118 : SecondCountableTopology (sp3) :=
  propLogic53 _ _ _ fact117 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact152 Shared00.fact159 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic53 _ _ _ fact119 Shared03.fact263 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact121 : BaireSpace (sp3) :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic123 _ _ _ _ _ fact71 fact118 fact121 fact115 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h309 : Nonempty ℝ := condition77
  have _h310 : Nonempty (Set.Ico (0 : ℝ) 1) := condition78
  propLogic163 _ _ _ Shared00.fact178 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h312 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h313 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic74 _ _ _ fact124 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h317 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h318 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic78 _ _ _ fact83 Shared03.fact292 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h320 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h315 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact118 fact126 h320
  exact h315
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h322 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h323 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic74 _ _ _ fact128 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact130 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h326 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h327 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic75 _ _ _ Shared03.fact280 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h330 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h331 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic75 _ _ _ Shared03.fact276 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h334 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h335 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic75 _ _ _ Shared03.fact275 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact133 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact195 Shared00.fact181 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic53 _ _ _ fact133 Shared03.fact271 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty (ℕ → ℝ) := by
  have h342 : Nonempty (ℕ → ℝ) := inferInstance
  exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty unitInterval := by
  have h345 : Nonempty unitInterval := inferInstance
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h346 : Nonempty unitInterval := condition136
  let : Nonempty unitInterval := h346
  have h344 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h344
private theorem fact138 : ¬(PreconnectedSpace (sp4)) :=
  have _h343 : Nonempty (ℕ → ℝ) := condition135
  have _h347 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact139 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h350 : Nonempty (ℕ → ℝ) := condition135
  have _h351 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact140 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact439 Shared02.fact28 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact141 : LocallyConnectedSpace (sp4) :=
  propLogic51 _ _ _ Shared02.fact289 fact140 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact143 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic54 _ _ _ Shared02.fact284 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact144 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact457 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact147 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact452 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact148 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact149 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact459 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact150 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic50 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact151 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact466 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic50 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared01.fact452 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic50 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact155 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact456 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact156 : ¬(DiscreteTopology (sp4)) :=
  propLogic50 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact157 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact444 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic50 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact159 : ¬(ContractibleSpace (sp4)) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact160 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact161 : ¬(CompactSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact274 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact162 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact288 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact163 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact296 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact164 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic154 _ _ _ Shared02.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic50 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact166 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic155 _ _ _ Shared02.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact167 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic55 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact168 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact282 fact166 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact169 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact170 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact447 Shared03.fact397 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact171 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact437 Shared03.fact387 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact173 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared02.fact295 fact170 Shared02.fact285 fact171 fact172 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact174 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact175 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic166 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic75 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact177 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact410 Shared03.fact388 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h428 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic167 _ _ _ _ _ Shared02.fact277 Shared02.fact287 fact177 Shared02.fact274 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact179 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic54 _ _ _ Shared02.fact283 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact180 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact281 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact181 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact280 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact182 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact279 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact183 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic54 _ _ _ Shared02.fact299 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact414 Shared03.fact372 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact185 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic51 _ _ _ Shared02.fact276 fact184 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact186 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic51 _ _ _ Shared02.fact295 fact170 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty (ℕ → ℕ) := by
  have h447 : Nonempty (ℕ → ℕ) := inferInstance
  exact h447
private theorem fact188 : ¬(PreconnectedSpace (sp8)) :=
  have _h448 : Nonempty (ℕ → ℕ) := condition187
  have _h449 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h452 : Nonempty (ℕ → ℕ) := condition187
  have _h453 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact190 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic42 _ _ _ fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic42 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic42 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic42 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic42 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact200 : ¬(DiscreteTopology (sp8)) :=
  propLogic43 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic42 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact202 : ¬(ContractibleSpace (sp8)) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact204 : ¬(CompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact205 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact206 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic43 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic42 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact208 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic46 _ _ _ Shared03.fact45 fact102 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h492 : Nonempty (ℕ → ℕ) := condition187
  have _h493 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic149 _ _ _ Shared03.fact48 fact74 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact211 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact173 Shared00.fact173 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic168 _ _ _ _ _ _ _ _ _ _ Shared03.fact19 fact133 Shared03.fact22 fact211 fact212 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic120 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact216 : SecondCountableTopology (sp8) :=
  propLogic41 _ _ _ Shared03.fact28 fact117 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic42 _ _ _ fact217 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h510 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h505 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact216 fact218 h510
  exact h505
private theorem fact220 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic42 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact221 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact222 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic41 _ _ _ Shared03.fact36 fact221 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact223 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact156 Shared00.fact163 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic41 _ _ _ Shared03.fact25 fact223 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact225 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact179 Shared00.fact172 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact226 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ Shared00.fact156 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact227 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact182 fact226 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact228 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic29 _ _ _ fact225 fact227 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ fact228 fact221 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic41 _ _ _ Shared03.fact56 fact229 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic41 _ _ _ Shared03.fact6 fact119 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact232 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic41 _ _ _ Shared03.fact19 fact133 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact233 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic78 _ _ _ Shared02.fact162 Shared00.fact169 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact234 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact235 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared02.fact198 Shared00.fact182 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact238 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact239 : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.LocalOrder.halfPlane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h546 : (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
  have h545 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic5 (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) fact239 h546
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h549 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h549
private theorem fact242 : ¬(PreconnectedSpace (sp0)) :=
  have _h548 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  have _h550 : Nonempty TopologyByExample.RationalTangentDisc := condition241
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h553 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  have _h554 : Nonempty TopologyByExample.RationalTangentDisc := condition241
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : LocallyConnectedSpace (sp0) :=
  propLogic41 _ _ _ fact140 Shared01.fact378 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact245 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic5 _ _ fact242 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact246 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic42 _ _ _ Shared00.fact283 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic43 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic43 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic43 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic43 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic43 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact253 : ¬(DiscreteTopology (sp0)) :=
  propLogic43 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic43 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact255 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact256 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact257 : ¬(CompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact358 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact259 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact449 Shared02.fact40 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact260 : SigmaCompactSpace (sp0) :=
  propLogic41 _ _ _ fact259 Shared01.fact392 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact262 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic169 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact263 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic170 _ _ _ _ _ _ _ _ _ _ _ _ _ fact166 Shared01.fact369 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact264 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact265 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact461 Shared03.fact393 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact266 : SecondCountableTopology (sp0) :=
  propLogic41 _ _ _ fact265 Shared01.fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact267 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared03.fact442 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (Bool)))
private theorem fact268 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic43 _ _ _ fact267 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact269 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic112 _ _ _ fact266 fact268 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact271 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic120 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact272 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic42 _ _ _ Shared00.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h615 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h612 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact266 fact272 h615
  exact h612
private theorem fact274 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic42 _ _ _ Shared00.fact287 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact422 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact276 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic41 _ _ _ fact275 Shared00.fact291 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact277 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact417 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic41 _ _ _ fact277 Shared00.fact286 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact463 Shared02.fact46 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic41 _ _ _ fact279 Shared00.fact318 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic41 _ _ _ fact184 Shared01.fact354 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact282 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic41 _ _ _ fact170 Shared01.fact390 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition283 : Nonempty ℕ := by
  have h637 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h637
  have h636 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h637
    exact (inferInstance))
  exact h636
private theorem fact284 : ¬(PreconnectedSpace (sp10)) :=
  have _h635 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h638 : Nonempty ℕ := condition283
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact285 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h641 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h642 : Nonempty ℕ := condition283
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact286 : LocallyConnectedSpace (sp10) :=
  propLogic51 _ _ _ fact74 Shared03.fact335 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic5 _ _ fact284 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact288 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic54 _ _ _ fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact289 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact290 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic54 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact291 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic54 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact292 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic54 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic54 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic54 _ _ _ fact91 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact295 : ¬(DiscreteTopology (sp10)) :=
  propLogic54 _ _ _ fact93 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact296 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic54 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact297 : ¬(ContractibleSpace (sp10)) :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact298 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact299 : ¬(CompactSpace (sp10)) :=
  propLogic54 _ _ _ fact107 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact300 : LocallyCompactSpace (sp10) :=
  propLogic51 _ _ _ fact211 Shared03.fact336 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact301 : SigmaCompactSpace (sp10) :=
  propLogic51 _ _ _ fact235 Shared03.fact354 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic54 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact303 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic55 _ _ _ Shared03.fact324 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h681 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h682 : Nonempty ℕ := condition283
  propLogic171 _ _ _ _ _ fact85 Shared03.fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact305 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact306 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic110 _ _ _ _ _ _ _ _ _ _ fact133 Shared03.fact18 fact102 Shared03.fact0 fact212 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact307 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact308 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic74 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact309 : SecondCountableTopology (sp10) :=
  propLogic51 _ _ _ fact117 Shared03.fact27 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact310 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic54 _ _ _ fact217 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h697 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h692 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact309 fact310 h697
  exact h692
private theorem fact312 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic54 _ _ _ fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact313 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic51 _ _ _ fact221 Shared03.fact317 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact314 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic51 _ _ _ fact223 Shared03.fact307 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact315 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic51 _ _ _ fact229 Shared03.fact365 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact316 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic51 _ _ _ fact119 Shared03.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact317 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic51 _ _ _ fact133 Shared03.fact18 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty Circle := by
  have h711 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.MetricFan := by
  have h713 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h713
private theorem fact320 : ¬(PreconnectedSpace (sp6)) :=
  have _h712 : Nonempty Circle := condition318
  have _h714 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic42 _ _ _ Shared03.fact176 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h717 : Nonempty Circle := condition318
  have _h718 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic42 _ _ _ Shared03.fact196 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h721 : Nonempty Circle := condition318
  have _h722 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic42 _ _ _ Shared03.fact194 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic119 _ _ _ Shared01.fact65 Shared03.fact203 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact325 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h729 : Nonempty Circle := condition318
  have _h730 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic43 _ _ _ Shared02.fact458 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h733 : Nonempty Circle := condition318
  have _h734 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic43 _ _ _ Shared02.fact454 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h737 : Nonempty Circle := condition318
  have _h738 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic43 _ _ _ Shared02.fact460 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h741 : Nonempty Circle := condition318
  have _h742 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic43 _ _ _ Shared02.fact468 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h745 : Nonempty Circle := condition318
  have _h746 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic43 _ _ _ Shared01.fact79 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(DiscreteTopology (sp6)) :=
  have _h749 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic72 _ _ Shared02.fact435 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h752 : Nonempty Circle := condition318
  have _h753 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic120 _ _ _ Shared02.fact443 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h756 : Nonempty Circle := condition318
  have _h757 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact428 Shared03.fact166 Shared03.fact197 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(ContractibleSpace (sp6)) :=
  propLogic43 _ _ _ Shared01.fact50 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic120 _ _ _ Shared01.fact66 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(CompactSpace (sp6)) :=
  have _h764 : Nonempty Circle := condition318
  have _h765 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic42 _ _ _ Shared03.fact169 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(LocallyCompactSpace (sp6)) :=
  have _h768 : Nonempty Circle := condition318
  have _h769 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic49 _ _ _ Shared03.fact163 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : SigmaCompactSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact449 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic46 _ _ _ Shared01.fact75 Shared03.fact195 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic43 _ _ _ Shared02.fact436 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h779 : Nonempty Circle := condition318
  have _h780 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic42 _ _ _ Shared03.fact168 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic122 _ _ _ fact340 fact338 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact342 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact343 : SecondCountableTopology (sp6) :=
  propLogic29 _ _ _ Shared02.fact417 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : T2Space (sp6) :=
  propLogic29 _ _ _ Shared02.fact451 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic76 _ _ _ _ _ fact337 fact343 fact344 fact336 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp6)))
private theorem fact346 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact347 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h794 : Nonempty Circle := condition318
  have _h795 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic120 _ _ _ Shared01.fact78 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h798 : Nonempty Circle := condition318
  have _h799 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic124 _ _ _ _ _ Shared02.fact404 Shared02.fact434 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h802 : Nonempty Circle := condition318
  have _h803 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic120 _ _ _ Shared02.fact424 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : RegularSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact418 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : T1Space (sp6) :=
  propLogic29 _ _ _ Shared02.fact452 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic61 _ _ _ _ _ fact337 fact350 fact351 fact332 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact353 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact354 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact419 Shared03.fact177 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : NormalSpace (sp6) :=
  propLogic172 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact404 Shared02.fact418 Shared02.fact417 Shared03.fact180 Shared03.fact179 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic25 _ _ _ fact355 fact353 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact408 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact416 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(PreconnectedSpace (sp7)) :=
  have _h824 : Nonempty Circle := condition318
  have _h825 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h828 : Nonempty Circle := condition318
  have _h829 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic42 _ _ _ Shared03.fact194 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact363 : T1Space (sp7) :=
  propLogic41 _ _ _ Shared02.fact452 Shared03.fact186 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic43 _ _ _ Shared02.fact458 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic2 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact366 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic43 _ _ _ Shared02.fact454 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic43 _ _ _ Shared02.fact460 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic43 _ _ _ Shared02.fact468 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic43 _ _ _ Shared01.fact79 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : ¬(DiscreteTopology (sp7)) :=
  propLogic43 _ _ _ Shared02.fact435 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic43 _ _ _ Shared02.fact443 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic41 _ _ _ Shared02.fact428 Shared03.fact190 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : ¬(ContractibleSpace (sp7)) :=
  propLogic5 _ _ fact360 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact374 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact375 : ¬(CompactSpace (sp7)) :=
  propLogic42 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic42 _ _ _ Shared03.fact163 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : SigmaCompactSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact449 Shared03.fact202 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic43 _ _ _ Shared01.fact75 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic117 _ _ _ Shared03.fact191 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nontrivial Circle := by
  have h870 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h870
private theorem fact381 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h871 : Nontrivial Circle := condition380
  have _h872 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact49 Shared03.fact197 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ fact381 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact383 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic173 _ _ _ _ _ _ _ Shared02.fact417 Shared03.fact184 Shared03.fact170 Shared03.fact182 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact384 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic5 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact385 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic120 _ _ _ Shared01.fact78 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : SecondCountableTopology (sp7) :=
  propLogic41 _ _ _ Shared02.fact417 Shared03.fact184 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact387 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic43 _ _ _ Shared02.fact424 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h887 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h882 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact386 fact387 h887
  exact h882
private theorem fact389 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact413 Shared03.fact181 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact414 Shared03.fact188 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact391 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact419 Shared03.fact177 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact392 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact463 Shared03.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact393 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact408 Shared03.fact172 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact394 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic41 _ _ _ Shared02.fact416 Shared03.fact201 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition395 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h902 : Nonempty Circle := condition318
  let : Nonempty Circle := h902
  have h901 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h901
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition396 : Nonempty Bool := by
  have h905 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h905
  have h904 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h905
    exact (inferInstance))
  exact h904
private theorem fact397 : ¬(PreconnectedSpace (sp9)) :=
  have _h903 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition395
  have _h906 : Nonempty Bool := condition396
  propLogic52 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact398 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h909 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition395
  have _h910 : Nonempty Bool := condition396
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact399 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact442 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact400 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact401 : T1Space (sp9) :=
  propLogic41 _ _ _ Shared02.fact453 Shared02.fact42 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact459 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact403 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic2 _ _ _ fact401 fact402 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact404 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact455 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact405 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact461 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact469 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact407 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact446 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact408 : ¬(DiscreteTopology (sp9)) :=
  propLogic43 _ _ _ Shared02.fact423 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact409 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic43 _ _ _ Shared02.fact444 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact410 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic41 _ _ _ Shared02.fact430 Shared02.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact411 : ¬(ContractibleSpace (sp9)) :=
  propLogic5 _ _ fact398 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact412 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic4 _ _ fact397 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact413 : CompactSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact405 Shared03.fact388 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact414 : LocallyCompactSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact440 Shared03.fact387 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact415 : SigmaCompactSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact450 Shared02.fact40 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact416 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic42 _ _ _ Shared02.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact417 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic117 _ _ _ Shared02.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact418 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h951 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition395
  have _h952 : Nonempty Bool := condition396
  propLogic149 _ _ _ Shared02.fact442 Shared02.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact419 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic5 _ _ fact418 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact420 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic29 _ _ _ Shared02.fact412 Shared03.fact404 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact421 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic5 _ _ fact419 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact422 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic49 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact423 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic109 _ _ _ _ _ Shared02.fact405 Shared03.fact388 Shared02.fact438 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact424 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic43 _ _ _ Shared02.fact425 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact425 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact422 Shared02.fact16 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact426 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact427 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact427 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact420 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact428 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact467 Shared02.fact46 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact429 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact409 Shared03.fact372 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact430 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic41 _ _ _ Shared02.fact448 Shared03.fact397 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact431 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h979 : Nonempty unitInterval := condition136
  have _h980 : Nonempty Bool := condition396
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact432 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h983 : Nonempty unitInterval := condition136
  have _h984 : Nonempty Bool := condition396
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact433 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact434 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact429 Shared02.fact42 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact435 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic2 _ _ _ fact434 fact145 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact436 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact424 Shared02.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact437 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact432 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact438 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact439 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h999 : Nonempty unitInterval := condition136
  have _h1000 : Nonempty Bool := condition396
  propLogic171 _ _ _ _ _ Shared03.fact452 Shared03.fact405 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact440 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact439 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact441 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact440 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1007 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h1006 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic174 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact410 Shared03.fact388 Shared03.fact434 Shared02.fact26 h1007
    exact h1006
private theorem fact443 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact416 Shared03.fact392 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact444 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared03.fact419 Shared02.fact16 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact445 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared01.fact49 Shared03.fact427 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact446 : TopologyByExample.PathPreconnectedSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared01.fact48 Shared01.fact162 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact447 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared01.fact72 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact448 : ¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval)) :=
  propLogic119 _ _ _ Shared01.fact65 Shared03.fact431 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact449 : ¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval)) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle × unitInterval)))
private theorem fact450 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval)) :=
  have _h1023 : Nonempty Circle := condition318
  have _h1024 : Nonempty unitInterval := condition136
  propLogic175 _ _ _ Shared02.fact458 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact451 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h1027 : Nonempty Circle := condition318
  have _h1028 : Nonempty unitInterval := condition136
  propLogic175 _ _ _ Shared02.fact454 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact452 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h1031 : Nonempty Circle := condition318
  have _h1032 : Nonempty unitInterval := condition136
  propLogic175 _ _ _ Shared02.fact460 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact453 : ¬(ZeroDimensionalSpace (Circle × unitInterval)) :=
  have _h1035 : Nonempty Circle := condition318
  have _h1036 : Nonempty unitInterval := condition136
  propLogic175 _ _ _ Shared02.fact468 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (unitInterval)))
private theorem fact454 : ¬(TopologyByExample.ScatteredSpace (Circle × unitInterval)) :=
  have _h1039 : Nonempty Circle := condition318
  have _h1040 : Nonempty unitInterval := condition136
  propLogic175 _ _ _ Shared01.fact79 («conditional_rule.product-scattered» (X := (Circle)) (Y := (unitInterval)))
private theorem fact455 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h1043 : Nonempty unitInterval := condition136
  propLogic13 _ _ Shared02.fact435 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact456 : ¬(TopologyByExample.PunctiformSpace (Circle × unitInterval)) :=
  have _h1046 : Nonempty Circle := condition318
  have _h1047 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared02.fact443 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact457 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) :=
  have _h1050 : Nonempty Circle := condition318
  have _h1051 : Nonempty unitInterval := condition136
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact44 Shared02.fact452 Shared02.fact436 Shared03.fact452 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact458 : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic175 _ _ _ Shared01.fact50 («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem fact459 : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogic176 _ _ _ Shared01.fact66 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact460 : CompactSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact404 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact461 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact439 Shared03.fact437 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact462 : SigmaCompactSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact449 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact463 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval)) :=
  propLogic178 _ _ _ Shared01.fact75 Shared01.fact449 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact464 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic175 _ _ _ Shared02.fact436 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
private theorem fact465 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact466 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact467 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact417 Shared03.fact461 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact468 : TopologyByExample.KCSpace unitInterval :=
  propLogic0 _ _ Shared03.fact428 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact469 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact470 : BaireSpace (Circle × unitInterval) :=
  have _h1077 : Nonempty Circle := condition318
  have _h1078 : Nonempty unitInterval := condition136
  propLogic179 _ _ _ _ _ _ _ Shared01.fact44 Shared03.fact437 fact469 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact471 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic123 _ _ _ _ _ fact445 fact467 fact470 fact465 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact472 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic5 _ _ fact466 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact473 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h1084 : Nonempty Circle := condition318
  have _h1085 : Nonempty unitInterval := condition136
  propLogic176 _ _ _ Shared01.fact78 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact474 : ¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder) :=
  have _h1088 : Nonempty Circle := condition318
  have _h1089 : Nonempty unitInterval := condition136
  propLogic180 _ _ _ _ _ Shared02.fact404 Shared02.fact434 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact475 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval)) :=
  have _h1092 : Nonempty Circle := condition318
  have _h1093 : Nonempty unitInterval := condition136
  propLogic119 _ _ _ Shared02.fact458 Shared03.fact457 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (unitInterval)))
private theorem fact476 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem fact477 : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogic181 _ _ _ _ _ Shared02.fact415 Shared03.fact436 Shared02.fact439 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact478 : TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ fact477 fact460 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × unitInterval)))
private theorem fact479 : TopologyByExample.CountableDimensionalSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact419 Shared03.fact417 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (unitInterval)))
private theorem fact480 : NormalSpace unitInterval :=
  propLogic6 _ _ Shared03.fact462 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
private theorem fact481 : PerfectlyNormalSpace unitInterval :=
  propLogic6 _ _ Shared03.fact412 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact482 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
private theorem fact483 : NormalSpace (Circle × unitInterval) :=
  propLogic182 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact404 Shared02.fact418 Shared02.fact417 fact480 fact482 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact484 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic25 _ _ _ fact483 fact478 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × unitInterval)))
private theorem fact485 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact408 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact486 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ Shared02.fact416 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact487 : PreconnectedSpace (sp11) :=
  propLogic58 _ _ Shared03.fact427 Shared03.fact427 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact488 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic58 _ _ Shared01.fact162 Shared01.fact162 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact489 : LocallyConnectedSpace (sp11) :=
  propLogic58 _ _ Shared03.fact439 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact490 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic183 _ _ Shared03.fact431 Shared03.fact431 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact491 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact492 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h1126 : Nonempty unitInterval := condition136
  have _h1127 : Nonempty unitInterval := condition136
  propLogic35 _ _ Shared03.fact457 («conditional_rule.product-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact493 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h1130 : Nonempty unitInterval := condition136
  have _h1131 : Nonempty unitInterval := condition136
  propLogic35 _ _ Shared03.fact452 («conditional_rule.product-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact494 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h1134 : Nonempty unitInterval := condition136
  have _h1135 : Nonempty unitInterval := condition136
  propLogic35 _ _ Shared03.fact459 («conditional_rule.product-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1138 : Nonempty unitInterval := condition136
  have _h1139 : Nonempty unitInterval := condition136
  propLogic35 _ _ Shared03.fact466 («conditional_rule.product-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact496 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h1142 : Nonempty unitInterval := condition136
  have _h1143 : Nonempty unitInterval := condition136
  propLogic35 _ _ Shared01.fact452 («conditional_rule.product-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact497 : ¬(DiscreteTopology (sp11)) :=
  have _h1146 : Nonempty unitInterval := condition136
  propLogic13 _ _ Shared03.fact456 («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact498 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  have _h1149 : Nonempty unitInterval := condition136
  have _h1150 : Nonempty unitInterval := condition136
  propLogic59 _ _ Shared03.fact444 («conditional_rule.product-punctiform-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact499 : CountablyCompactSpace unitInterval :=
  propLogic6 _ _ Shared03.fact410 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact500 : RegularSpace unitInterval :=
  propLogic6 _ _ Shared03.fact412 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact501 : BaireSpace unitInterval :=
  propLogic29 _ _ _ fact499 fact500 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact502 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  have _h1159 : Nonempty unitInterval := condition136
  have _h1160 : Nonempty unitInterval := condition136
  propLogic184 _ _ _ _ _ _ _ fact501 Shared03.fact429 Shared03.fact432 Shared03.fact452 («conditional_rule.product-cds-polish-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact503 : ContractibleSpace (sp11) :=
  propLogic36 _ _ Shared01.fact441 Shared01.fact441 («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact504 : TopologyByExample.FixedPointProperty (sp11) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem fact505 : CompactSpace (sp11) :=
  propLogic58 _ _ Shared03.fact410 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact506 : LocallyCompactSpace (sp11) :=
  propLogic58 _ _ Shared03.fact437 Shared03.fact437 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact507 : SigmaCompactSpace (sp11) :=
  propLogic58 _ _ Shared03.fact449 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact508 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic38 _ _ Shared01.fact449 Shared01.fact449 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact509 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic35 _ _ Shared03.fact432 («conditional_rule.product-has-isolated-point» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact510 : ¬(TopologyByExample.HomogeneousSpace (sp11)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem fact511 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic5 _ _ fact510 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact512 : SecondCountableTopology (sp11) :=
  propLogic58 _ _ Shared03.fact461 Shared03.fact461 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact513 : BaireSpace (sp11) :=
  have _h1180 : Nonempty unitInterval := condition136
  have _h1181 : Nonempty unitInterval := condition136
  propLogic185 _ _ _ _ _ fact501 Shared03.fact437 fact469 («conditional_rule.product-baire-transfers» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact514 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic123 _ _ _ _ _ fact487 fact512 fact513 fact510 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact515 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic5 _ _ fact511 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact516 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h1187 : Nonempty unitInterval := condition136
  have _h1188 : Nonempty unitInterval := condition136
  propLogic59 _ _ Shared01.fact451 («conditional_rule.product-rigid-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact517 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h1192 : Nonempty unitInterval := condition136
  have _h1193 : Nonempty unitInterval := condition136
  propLogic183 _ _ Shared03.fact457 Shared03.fact457 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h1195 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h1190 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact512 fact517 h1195
  exact h1190
private theorem fact519 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem fact520 : TopologyByExample.CWComplexSpace (sp11) :=
  propLogic186 _ _ _ Shared03.fact436 Shared03.fact436 Shared03.fact437 («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact521 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic25 _ _ _ fact520 fact505 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (sp11)))
private theorem fact522 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic58 _ _ Shared03.fact417 Shared03.fact417 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact523 : NormalSpace (sp11) :=
  propLogic187 _ _ _ _ _ _ Shared03.fact410 fact500 Shared03.fact461 fact480 fact482 («conditional_rule.product-normal-compact-regular-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact524 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic25 _ _ _ fact523 fact521 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
private theorem fact525 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic58 _ _ Shared03.fact414 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact526 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic58 _ _ Shared03.fact447 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-separable» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition527 : Nonempty TopologyByExample.ClopenDispersionTree.Space := by
  have h1211 : Nonempty TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition528 : Nonempty TopologyByExample.RSWSpace := by
  have h1213 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h1213
private theorem fact529 : ¬(PreconnectedSpace (sp1)) :=
  have _h1212 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition527
  have _h1214 : Nonempty TopologyByExample.RSWSpace := condition528
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact530 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1217 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition527
  have _h1218 : Nonempty TopologyByExample.RSWSpace := condition528
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact531 : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact532 : TopologyByExample.BiconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact531 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact533 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact534 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact533 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact535 : T2Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact536 : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) := TopologyByExample.clopenDispersionTree_not_subsingleton
private theorem fact537 : ¬(LocallyConnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic30 _ _ _ _ fact532 fact535 fact536 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact538 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic43 _ _ _ fact537 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact539 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact540 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact541 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic7 _ _ _ fact532 fact535 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact542 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic41 _ _ _ fact541 Shared01.fact427 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact543 : PreconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact532 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact544 : ¬(TotallyDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic32 _ _ _ fact543 fact536 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact545 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic43 _ _ _ fact544 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact546 : ¬(TotallySeparatedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact547 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic43 _ _ _ fact546 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact548 : T1Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact549 : T0Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact550 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic31 _ _ _ fact549 fact546 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact550 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact552 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic26 _ _ _ fact548 fact544 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact553 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic43 _ _ _ fact552 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact554 : ¬(DiscreteTopology TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic37 _ _ _ fact543 fact536 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact555 : ¬(DiscreteTopology (sp1)) :=
  propLogic43 _ _ _ fact554 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact556 : TopologyByExample.PunctiformSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic22 _ _ _ fact535 fact532 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact557 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic41 _ _ _ fact556 Shared01.fact424 («conditional_rule.sum-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact558 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact531 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact559 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic41 _ _ _ fact558 Shared01.fact421 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact560 : ¬(ContractibleSpace (sp1)) :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact561 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact562 : ¬(CompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic188 _ _ _ _ fact535 fact532 fact536 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact563 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ fact562 («conditional_rule.sum-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact564 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic189 _ _ _ _ fact535 fact532 fact536 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact565 : ¬(LocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic5 _ _ fact564 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact566 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact567 : ParacompactSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact568 : NormalSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic29 _ _ _ fact567 fact535 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact569 : ¬(SigmaCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic190 _ _ _ _ _ fact535 fact568 fact532 fact536 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact570 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact569 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact571 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic42 _ _ _ Shared01.fact423 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact572 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic117 _ _ _ Shared01.fact422 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition573 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := by
  have h1299 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1299
private theorem fact574 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1300 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition573
  have _h1301 : Nonempty TopologyByExample.RSWSpace := condition528
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact543 Shared01.fact420 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact575 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact576 : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact577 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact578 : BaireSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact579 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic191 _ _ _ _ fact531 fact548 fact536 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact580 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic123 _ _ _ _ _ fact543 fact576 fact578 fact579 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact581 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h1314 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition573
  have _h1315 : Nonempty TopologyByExample.RSWSpace := condition528
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ fact577 Shared01.fact410 fact543 Shared01.fact420 fact580 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact582 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact575 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact583 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic49 _ _ _ Shared01.fact425 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact584 : SecondCountableTopology (sp1) :=
  propLogic41 _ _ _ fact576 Shared01.fact411 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact585 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic11 _ _ _ fact543 fact537 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact586 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic43 _ _ _ fact585 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1328 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1321 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact584 fact586 h1328
  exact h1321
private theorem fact588 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic42 _ _ _ Shared01.fact419 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact589 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic42 _ _ _ Shared01.fact418 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact590 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic42 _ _ _ Shared01.fact413 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact591 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic42 _ _ _ Shared01.fact412 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact592 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic41 _ _ _ fact533 Shared01.fact406 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact593 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic41 _ _ _ fact577 Shared01.fact410 («conditional_rule.sum-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact594 : ¬(PreconnectedSpace (sp5)) :=
  have _h1342 : Nonempty ℝ := condition77
  have _h1343 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact595 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1346 : Nonempty ℝ := condition77
  have _h1347 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic52 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact596 : LocallyConnectedSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact176 fact140 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact597 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic5 _ _ fact594 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact598 : T1Space (sp5) :=
  propLogic51 _ _ _ Shared02.fact272 fact434 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact599 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact600 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ _ fact598 fact599 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact601 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact602 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic50 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact603 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact604 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic50 _ _ _ fact153 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact605 : ¬(DiscreteTopology (sp5)) :=
  propLogic50 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact606 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic50 _ _ _ fact157 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact607 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic51 _ _ _ Shared02.fact270 fact436 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact608 : ¬(ContractibleSpace (sp5)) :=
  propLogic5 _ _ fact595 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact609 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic4 _ _ fact594 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact610 : ¬(CompactSpace (sp5)) :=
  propLogic54 _ _ _ Shared02.fact149 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact611 : LocallyCompactSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact173 fact171 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact612 : SigmaCompactSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact198 fact259 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact613 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ fact164 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact614 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic55 _ _ _ fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact615 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact163 fact166 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact616 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ fact615 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact617 : SecondCountableTopology (sp5) :=
  propLogic51 _ _ _ Shared02.fact181 fact265 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact618 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic50 _ _ _ fact267 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact619 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic112 _ _ _ fact617 fact618 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact620 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ fact616 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact621 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic75 _ _ _ fact175 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact622 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1402 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition137
  propLogic167 _ _ _ _ _ Shared02.fact160 Shared02.fact170 fact177 Shared02.fact149 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact623 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic51 _ _ _ Shared02.fact155 fact443 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact624 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact268 fact444 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact625 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact269 fact275 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact626 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact156 fact277 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact627 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact273 fact279 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact628 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact152 fact184 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact629 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic51 _ _ _ Shared02.fact195 fact170 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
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
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact70, fact72, fact74, fact233, fact234, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact192, fact104, fact76, fact107, fact211, fact235, fact111, fact102, fact236, fact237, fact212, fact238, fact124, fact240, fact217, fact128, fact221, fact223, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact70) (dec_true fact72) (dec_true fact74) (dec_false fact233) (dec_false fact234) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact192) (dec_true fact104) (dec_false fact76) (dec_false fact107) (dec_true fact211) (dec_true fact235) (dec_false fact111) (dec_false fact102) (dec_false fact236) (dec_false fact237) (dec_false fact212) (dec_false fact238) (dec_false fact124) (dec_false fact240) (dec_false fact217) (dec_false fact128) (dec_true fact221) (dec_true fact223) (dec_true fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact119, fact133⟩, realises76⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact242, fact243, fact244, fact245, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact246, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact263, fact264, fact269, fact270, fact271, fact273, fact272, fact274, fact276, fact278, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact246) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact272) (dec_false fact274) (dec_true fact276) (dec_true fact278) (dec_true fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact281, fact282⟩, realises81⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact284, fact285, fact286, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact288, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact311, fact310, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact288) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact311) (dec_false fact310) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact316, fact317⟩, realises83⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact341, fact342, fact345, fact346, fact347, fact348, fact349, fact352, fact353, fact354, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_true fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact357, fact358⟩, realises108⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact359, fact360, fact361, fact362, fact365, fact364, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact381, fact382, fact383, fact384, fact385, fact388, fact387, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact365) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_true fact379) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact388) (dec_false fact387) (dec_true fact389) (dec_true fact390) (dec_true fact391) (dec_true fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact393, fact394⟩, realises133⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact397, fact398, fact399, fact400, fact403, fact402, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact403) (dec_false fact402) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact429, fact430⟩, realises148⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact431, fact432, fact140, fact433, fact435, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact436, fact437, fact438, fact177, fact171, fact259, fact164, fact166, fact439, fact440, fact172, fact441, fact175, fact442, fact443, fact444, fact275, fact277, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact431) (dec_false fact432) (dec_true fact140) (dec_false fact433) (dec_false fact435) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_true fact177) (dec_true fact171) (dec_true fact259) (dec_false fact164) (dec_true fact166) (dec_false fact439) (dec_false fact440) (dec_false fact172) (dec_false fact441) (dec_false fact175) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_true fact275) (dec_true fact277) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact184, fact170⟩, realises173⟩
-- 1110000000000001110000000000111: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × unitInterval)) ∧ (LocallyConnectedSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallySeparatedSpace (Circle × unitInterval))) ∧ (¬(ZeroDimensionalSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × unitInterval))) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval))) ∧ (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (CompactSpace (Circle × unitInterval)) ∧ (LocallyCompactSpace (Circle × unitInterval)) ∧ (SigmaCompactSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval)) := ⟨fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact471, fact472, fact473, fact474, fact475, fact476, fact478, fact479, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  Core.mk_realises 1879277575 (dec_true fact445) (dec_true fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_true fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact478) (dec_true fact479) (dec_true fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, ⟨fact485, fact486⟩, realises191⟩
-- 1110000000000111110000000000111: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (PreconnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (unitInterval × unitInterval)) ∧ (LocallyConnectedSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval × unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval × unitInterval))) ∧ (¬(DiscreteTopology (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (unitInterval × unitInterval))) ∧ (ContractibleSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (CompactSpace (unitInterval × unitInterval)) ∧ (LocallyCompactSpace (unitInterval × unitInterval)) ∧ (SigmaCompactSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval × unitInterval))) ∧ (¬(∃ o : LinearOrder (unitInterval × unitInterval), @OrderTopology (unitInterval × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval × unitInterval)) := ⟨fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact514, fact515, fact516, fact518, fact517, fact519, fact521, fact522, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  Core.mk_realises 1879302151 (dec_true fact487) (dec_true fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact518) (dec_false fact517) (dec_false fact519) (dec_true fact521) (dec_true fact522) (dec_true fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  ⟨(unitInterval × unitInterval), inferInstance, ⟨fact525, fact526⟩, realises192⟩
-- 0000010000011000000100000000000: sum(clopen-dispersion-tree, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(PreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact529, fact530, fact538, fact539, fact540, fact542, fact545, fact547, fact551, fact553, fact555, fact557, fact559, fact560, fact561, fact563, fact566, fact570, fact571, fact572, fact574, fact575, fact581, fact582, fact583, fact587, fact586, fact588, fact589, fact590, fact591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (530464 : Nat).testBit i.val) :=
  Core.mk_realises 530464 (dec_false fact529) (dec_false fact530) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_true fact542) (dec_false fact545) (dec_false fact547) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_true fact557) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact563) (dec_false fact566) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_false fact574) (dec_false fact575) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact587) (dec_false fact586) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact592, fact593⟩, realises204⟩
-- 0010000000001000110100000011111: sum(real-line, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) := ⟨fact594, fact595, fact596, fact597, fact600, fact599, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  Core.mk_realises 2081099780 (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact600) (dec_false fact599) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_true fact626) (dec_true fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact628, fact629⟩, realises213⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
