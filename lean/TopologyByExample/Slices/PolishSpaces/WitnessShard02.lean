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
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact2 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact1 Shared03.fact249 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact4 Shared03.fact248 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact11 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact12 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic12 _ _ _ fact3 fact11 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact13 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  have _h22 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact12 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact15 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic120 _ _ _ fact14 («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic15 _ _ _ fact4 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact17 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h32 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact16 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact19 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h39 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact18 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact21 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h44 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h45 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact20 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact22 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact23 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact24 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ _ fact1 fact23 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h54 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h55 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact24 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact27 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact28 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic16 _ _ _ fact28 fact18 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact30 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h64 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic51 _ _ _ fact29 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(DiscreteTopology (sp2)) :=
  have _h68 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic84 _ _ fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact33 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic10 _ _ _ fact32 fact18 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact34 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h73 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h74 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact33 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h77 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h78 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact263 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem fact37 : ContractibleSpace (sp2) :=
  propLogic48 _ _ _ fact36 Shared03.fact247 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact38 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic56 _ _ _ Shared03.fact265 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(CompactSpace (sp2)) :=
  have _h85 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h86 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic50 _ _ _ Shared03.fact242 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(LocallyCompactSpace (sp2)) :=
  have _h89 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h90 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact266 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(SigmaCompactSpace (sp2)) :=
  have _h93 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h94 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic50 _ _ _ Shared03.fact241 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  have _h100 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic54 _ _ _ fact43 Shared03.fact268 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ _ fact1 fact28 fact11 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic51 _ _ _ fact45 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h109 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h110 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic50 _ _ _ Shared03.fact278 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic121 _ _ _ fact47 fact44 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact50 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact53 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact52 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact26 fact42 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact54 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact56 : BaireSpace (sp2) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic122 _ _ _ _ _ fact2 fact53 fact56 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact60 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h134 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h135 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic120 _ _ _ fact59 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h139 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h138 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact1 fact6 h139
  exact h138
private theorem fact62 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h140 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h141 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic123 _ _ _ _ _ fact32 fact61 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h144 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h145 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic124 _ _ _ fact16 Shared03.fact271 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h148 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h149 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact261 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h152 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h153 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact260 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h156 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h157 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact256 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h160 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition7
  have _h161 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic56 _ _ _ Shared03.fact255 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact68 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact96 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact71 : PreconnectedSpace (sp3) :=
  propLogic60 _ _ _ fact70 Shared03.fact249 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact72 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact95 Shared01.fact60 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic60 _ _ _ fact72 Shared03.fact248 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact74 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact112 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact75 : LocallyConnectedSpace (sp3) :=
  propLogic60 _ _ _ fact74 Shared03.fact267 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty ℝ := by
  have h181 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h183 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h183
private theorem fact78 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h182 : Nonempty ℝ := condition76
  have _h184 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic162 _ _ _ Shared01.fact54 («conditional_rule.product-biconnected-factors» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h187 : Nonempty ℝ := condition76
  let : Nonempty ℝ := h187
  have h188 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h188
  have h186 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h186
private theorem fact80 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  have _h189 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h190 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic96 _ _ _ fact78 («conditional_rule.product-biconnected-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact81 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic162 _ _ _ Shared01.fact65 («conditional_rule.product-has-dispersion-point-factors» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic96 _ _ _ fact81 («conditional_rule.product-has-dispersion-point-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h198 : Nonempty ℝ := condition76
  have _h199 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact74 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h201 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h202 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact83 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h206 : Nonempty ℝ := condition76
  have _h207 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact81 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h209 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h210 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact85 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact87 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h214 : Nonempty ℝ := condition76
  have _h215 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact82 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact88 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h217 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h218 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact87 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact89 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h222 : Nonempty ℝ := condition76
  have _h223 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact83 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h225 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h226 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact89 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h230 : Nonempty ℝ := condition76
  have _h231 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact77 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h233 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h234 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact91 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact93 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h238 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic26 _ _ Shared03.fact99 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact94 : ¬(DiscreteTopology (sp3)) :=
  have _h240 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic84 _ _ fact93 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h244 : Nonempty ℝ := condition76
  have _h245 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic162 _ _ _ Shared01.fact75 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h247 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h248 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic96 _ _ _ fact95 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact97 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact98 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h251 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h252 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic96 _ _ _ fact97 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact99 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact100 : ContractibleSpace (sp3) :=
  propLogic58 _ _ _ fact99 Shared03.fact247 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
private theorem fact102 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic96 _ _ _ fact101 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact103 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h260 : Nonempty ℝ := condition76
  have _h261 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic163 _ _ _ Shared01.fact55 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact104 : ¬(CompactSpace (sp3)) :=
  have _h263 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h264 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic61 _ _ _ fact103 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact105 : ¬(LocallyCompactSpace (sp3)) :=
  have _h267 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h268 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic97 _ _ _ Shared03.fact266 («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact106 : ¬(SigmaCompactSpace (sp3)) :=
  have _h271 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h272 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic57 _ _ _ Shared03.fact241 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact107 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic164 _ _ _ Shared03.fact121 Shared01.fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact107 Shared03.fact268 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact109 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic163 _ _ _ Shared01.fact68 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact110 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic61 _ _ _ fact109 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact111 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h284 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h285 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic57 _ _ _ Shared03.fact278 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic121 _ _ _ fact111 fact108 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact114 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact117 Shared01.fact78 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact115 : SecondCountableTopology (sp3) :=
  propLogic60 _ _ _ fact114 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact88 Shared01.fact59 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic60 _ _ _ fact116 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact118 : BaireSpace (sp3) :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic122 _ _ _ _ _ fact71 fact115 fact118 fact112 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact121 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h306 : Nonempty ℝ := condition76
  have _h307 : Nonempty (Set.Ico (0 : ℝ) 1) := condition77
  propLogic162 _ _ _ Shared01.fact76 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact122 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h309 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h310 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic96 _ _ _ fact121 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact123 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h314 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h315 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic99 _ _ _ fact83 Shared03.fact271 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h317 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h312 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact115 fact123 h317
  exact h312
private theorem fact125 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact126 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h319 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h320 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic96 _ _ _ fact125 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact127 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h323 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h324 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic97 _ _ _ Shared03.fact260 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact128 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h327 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h328 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic97 _ _ _ Shared03.fact256 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact129 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h331 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h332 : Nonempty TopologyByExample.RigidRealPower := condition8
  propLogic97 _ _ _ Shared03.fact255 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact130 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact131 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact131 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic60 _ _ _ fact130 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition132 : Nonempty (ℕ → ℝ) := by
  have h339 : Nonempty (ℕ → ℝ) := inferInstance
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty unitInterval := by
  have h342 : Nonempty unitInterval := inferInstance
  exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h343 : Nonempty unitInterval := condition133
  let : Nonempty unitInterval := h343
  have h341 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h341
private theorem fact135 : ¬(PreconnectedSpace (sp4)) :=
  have _h340 : Nonempty (ℕ → ℝ) := condition132
  have _h344 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact136 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h347 : Nonempty (ℕ → ℝ) := condition132
  have _h348 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact137 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact431 Shared02.fact193 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact138 : LocallyConnectedSpace (sp4) :=
  propLogic58 _ _ _ Shared03.fact191 fact137 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact139 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic61 _ _ _ Shared03.fact186 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact449 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic57 _ _ _ fact142 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact144 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact444 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact145 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic57 _ _ _ fact144 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact451 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact147 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic57 _ _ _ fact146 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact148 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact458 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic57 _ _ _ fact148 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared01.fact593 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic57 _ _ _ fact150 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact152 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact448 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact153 : ¬(DiscreteTopology (sp4)) :=
  propLogic57 _ _ _ fact152 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact154 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact436 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic57 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact156 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact158 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact159 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact160 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact198 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic154 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic57 _ _ _ fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact163 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic155 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact164 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic62 _ _ _ fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact165 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact429 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact166 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h409 : Nonempty (ℕ → ℝ) := condition132
  have _h410 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic165 _ _ _ _ _ Shared03.fact190 fact165 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact167 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact168 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact439 Shared03.fact328 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact170 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ Shared03.fact197 fact168 Shared03.fact187 fact165 fact169 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact171 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact172 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic166 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic97 _ _ _ fact172 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact174 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact402 Shared03.fact303 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact175 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h427 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic167 _ _ _ _ _ Shared03.fact179 Shared03.fact189 fact174 Shared03.fact176 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact176 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic61 _ _ _ Shared03.fact185 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact177 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact183 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact178 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact182 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact179 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact181 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact180 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact201 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact181 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact406 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic58 _ _ _ Shared03.fact178 fact181 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact183 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic58 _ _ _ Shared03.fact197 fact168 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition184 : Nonempty (ℕ → ℕ) := by
  have h446 : Nonempty (ℕ → ℕ) := inferInstance
  exact h446
private theorem fact185 : ¬(PreconnectedSpace (sp8)) :=
  have _h447 : Nonempty (ℕ → ℕ) := condition184
  have _h448 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact186 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h451 : Nonempty (ℕ → ℕ) := condition184
  have _h452 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact187 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact188 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact189 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic50 _ _ _ fact97 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact190 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact191 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic50 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact192 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic50 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact193 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic50 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic50 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact195 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ Shared02.fact53 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact196 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact197 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic50 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact198 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact199 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact200 : ¬(CompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact201 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact202 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact203 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic50 _ _ _ fact107 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic54 _ _ _ Shared02.fact46 fact109 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact205 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h491 : Nonempty (ℕ → ℕ) := condition184
  have _h492 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  propLogic149 _ _ _ Shared02.fact49 fact74 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact207 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact109 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact209 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic168 _ _ _ _ _ _ _ _ _ _ Shared02.fact56 fact130 Shared02.fact45 fact207 fact208 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact210 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic120 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact212 : SecondCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared02.fact25 fact114 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact213 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic50 _ _ _ fact213 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h509 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h504 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact212 fact214 h509
  exact h504
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic50 _ _ _ fact125 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact217 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact218 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact33 fact217 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact219 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact92 Shared01.fact63 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact22 fact219 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact221 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact115 Shared01.fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact222 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact56 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact223 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact118 fact222 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact224 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ _ fact221 fact223 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ fact224 fact217 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact226 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact62 fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact227 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact8 fact116 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact228 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact56 fact130 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact229 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic17 _ _ _ Shared03.fact134 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h541 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h540 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact114 fact213 h541
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h544 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h544
private theorem fact235 : ¬(PreconnectedSpace (sp0)) :=
  have _h543 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  have _h545 : Nonempty TopologyByExample.RationalTangentDisc := condition234
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact236 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h548 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  have _h549 : Nonempty TopologyByExample.RationalTangentDisc := condition234
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact237 : LocallyConnectedSpace (sp0) :=
  propLogic48 _ _ _ fact137 Shared01.fact423 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact238 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact239 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic50 _ _ _ Shared00.fact330 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact240 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact239 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact144 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic51 _ _ _ fact146 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic51 _ _ _ fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact246 : ¬(DiscreteTopology (sp0)) :=
  propLogic51 _ _ _ fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact247 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic51 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact248 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact249 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact250 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared01.fact371 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared01.fact418 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact252 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact441 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact253 : SigmaCompactSpace (sp0) :=
  propLogic48 _ _ _ fact252 Shared01.fact451 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact255 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic169 _ _ _ fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h590 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  have _h591 : Nonempty TopologyByExample.RationalTangentDisc := condition234
  propLogic137 _ _ _ _ _ fact165 Shared01.fact418 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact258 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact453 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact259 : SecondCountableTopology (sp0) :=
  propLogic48 _ _ _ fact258 Shared01.fact445 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact260 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact420 Shared03.fact390 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
private theorem fact261 : T2Space (sp0) :=
  propLogic48 _ _ _ fact260 Shared01.fact454 («conditional_rule.sum-t2» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic98 _ _ _ _ _ fact253 fact259 fact261 fact251 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact263 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact264 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic120 _ _ _ fact172 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact265 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic50 _ _ _ Shared00.fact327 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h612 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h609 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact259 fact265 h612
  exact h609
private theorem fact267 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact325 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact268 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact414 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact269 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact268 Shared00.fact328 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact270 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact409 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact271 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact270 Shared00.fact324 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact272 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact455 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact273 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ fact272 Shared00.fact354 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic48 _ _ _ fact181 Shared01.fact378 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact275 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic48 _ _ _ fact168 Shared01.fact444 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty ℕ := by
  have h634 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h634
  have h633 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h634
    exact (inferInstance))
  exact h633
private theorem fact277 : ¬(PreconnectedSpace (sp10)) :=
  have _h632 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h635 : Nonempty ℕ := condition276
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h638 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h639 : Nonempty ℕ := condition276
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact279 : LocallyConnectedSpace (sp10) :=
  propLogic58 _ _ _ fact74 Shared02.fact343 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact280 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact281 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic61 _ _ _ fact97 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact281 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic61 _ _ _ fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact284 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic61 _ _ _ fact85 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact285 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic61 _ _ _ fact87 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic61 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic61 _ _ _ fact91 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact288 : ¬(DiscreteTopology (sp10)) :=
  propLogic61 _ _ _ fact93 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact289 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic61 _ _ _ fact95 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact290 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact291 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact292 : ¬(CompactSpace (sp10)) :=
  propLogic61 _ _ _ fact103 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact293 : LocallyCompactSpace (sp10) :=
  propLogic58 _ _ _ fact207 Shared02.fact344 («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact294 : SigmaCompactSpace (sp10) :=
  propLogic58 _ _ _ fact229 Shared02.fact364 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic61 _ _ _ fact107 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact296 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic62 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h678 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition79
  have _h679 : Nonempty ℕ := condition276
  propLogic170 _ _ _ _ _ fact85 Shared02.fact39 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact298 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic104 _ _ _ _ _ _ _ _ _ _ fact130 Shared02.fact55 fact109 Shared02.fact3 fact208 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact301 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic96 _ _ _ fact121 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact302 : SecondCountableTopology (sp10) :=
  propLogic58 _ _ _ fact114 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic61 _ _ _ fact213 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h694 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h689 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact302 fact303 h694
  exact h689
private theorem fact305 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic61 _ _ _ fact125 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact306 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic58 _ _ _ fact217 Shared02.fact325 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact307 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic58 _ _ _ fact219 Shared02.fact315 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact308 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic58 _ _ _ fact225 Shared02.fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic58 _ _ _ fact116 Shared02.fact7 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact310 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic58 _ _ _ fact130 Shared02.fact55 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty Circle := by
  have h708 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty TopologyByExample.MetricFan := by
  have h710 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h710
private theorem fact313 : ¬(PreconnectedSpace (sp6)) :=
  have _h709 : Nonempty Circle := condition311
  have _h711 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic50 _ _ _ Shared02.fact226 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h714 : Nonempty Circle := condition311
  have _h715 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic50 _ _ _ Shared02.fact246 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact315 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h718 : Nonempty Circle := condition311
  have _h719 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic50 _ _ _ Shared02.fact244 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  have _h722 : Nonempty Circle := condition311
  have _h723 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic120 _ _ _ Shared01.fact7 («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic120 _ _ _ Shared01.fact31 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h728 : Nonempty Circle := condition311
  have _h729 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h732 : Nonempty Circle := condition311
  have _h733 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic51 _ _ _ Shared03.fact394 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h736 : Nonempty Circle := condition311
  have _h737 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic51 _ _ _ Shared03.fact400 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h740 : Nonempty Circle := condition311
  have _h741 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic51 _ _ _ Shared03.fact408 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h744 : Nonempty Circle := condition311
  have _h745 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic51 _ _ _ Shared01.fact42 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(DiscreteTopology (sp6)) :=
  have _h748 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic84 _ _ Shared03.fact367 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h751 : Nonempty Circle := condition311
  have _h752 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic120 _ _ _ Shared03.fact378 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h755 : Nonempty Circle := condition311
  have _h756 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact360 Shared02.fact216 Shared02.fact247 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact326 : ¬(ContractibleSpace (sp6)) :=
  propLogic51 _ _ _ Shared01.fact14 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic120 _ _ _ Shared01.fact29 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(CompactSpace (sp6)) :=
  have _h763 : Nonempty Circle := condition311
  have _h764 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic50 _ _ _ Shared02.fact219 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(LocallyCompactSpace (sp6)) :=
  have _h767 : Nonempty Circle := condition311
  have _h768 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic56 _ _ _ Shared02.fact213 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : SigmaCompactSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact385 Shared02.fact252 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic54 _ _ _ Shared01.fact38 Shared02.fact245 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic51 _ _ _ Shared03.fact368 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have _h778 : Nonempty Circle := condition311
  have _h779 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic50 _ _ _ Shared02.fact218 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic121 _ _ _ fact333 fact331 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h2 := h2))
private theorem fact335 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact336 : SecondCountableTopology (sp6) :=
  propLogic1 _ _ _ Shared03.fact346 Shared02.fact234 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : T2Space (sp6) :=
  propLogic1 _ _ _ Shared03.fact387 Shared02.fact235 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic98 _ _ _ _ _ fact330 fact336 fact337 fact329 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp6)))
private theorem fact339 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact340 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h793 : Nonempty Circle := condition311
  have _h794 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic120 _ _ _ Shared01.fact41 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h797 : Nonempty Circle := condition311
  have _h798 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic123 _ _ _ _ _ Shared03.fact334 Shared03.fact366 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h801 : Nonempty Circle := condition311
  have _h802 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic120 _ _ _ Shared03.fact356 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : RegularSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact347 Shared02.fact249 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : T1Space (sp6) :=
  propLogic1 _ _ _ Shared03.fact388 Shared02.fact236 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic4 _ _ _ _ _ fact330 fact343 fact344 fact325 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact346 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp6)))
private theorem fact347 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact348 Shared02.fact227 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : NormalSpace (sp6) :=
  propLogic171 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact334 Shared03.fact347 Shared03.fact346 Shared02.fact230 Shared02.fact229 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic17 _ _ _ fact348 fact346 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact338 Shared02.fact222 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact345 Shared02.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : ¬(PreconnectedSpace (sp7)) :=
  have _h823 : Nonempty Circle := condition311
  have _h824 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h827 : Nonempty Circle := condition311
  have _h828 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact244 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact355 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact356 : T1Space (sp7) :=
  propLogic48 _ _ _ Shared03.fact388 Shared02.fact236 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact398 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic21 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact359 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact394 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact400 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact408 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact42 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact363 : ¬(DiscreteTopology (sp7)) :=
  propLogic51 _ _ _ Shared03.fact367 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact364 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic51 _ _ _ Shared03.fact378 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact365 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic48 _ _ _ Shared03.fact360 Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact366 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact367 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact368 : ¬(CompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact219 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared02.fact213 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact370 : SigmaCompactSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact385 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact38 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic110 _ _ _ Shared02.fact241 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nontrivial Circle := by
  have h869 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h869
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h870 : Nontrivial Circle := condition373
  have _h871 : Nonempty TopologyByExample.MetricFan := condition312
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact13 Shared02.fact247 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact376 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact346 Shared02.fact234 Shared02.fact220 Shared02.fact232 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact378 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic120 _ _ _ Shared01.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : SecondCountableTopology (sp7) :=
  propLogic48 _ _ _ Shared03.fact346 Shared02.fact234 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact380 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic51 _ _ _ Shared03.fact356 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h886 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h881 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact379 fact380 h886
  exact h881
private theorem fact382 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact342 Shared02.fact231 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact343 Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact384 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact348 Shared02.fact227 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact403 Shared02.fact256 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact338 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact387 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic48 _ _ _ Shared03.fact345 Shared02.fact251 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition388 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h901 : Nonempty Circle := condition311
  let : Nonempty Circle := h901
  have h900 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h900
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty Bool := by
  have h904 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h904
  have h903 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h904
    exact (inferInstance))
  exact h903
private theorem fact390 : ¬(PreconnectedSpace (sp9)) :=
  have _h902 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition388
  have _h905 : Nonempty Bool := condition389
  propLogic59 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact391 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h908 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition388
  have _h909 : Nonempty Bool := condition389
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact392 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact377 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact393 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact394 : T1Space (sp9) :=
  propLogic48 _ _ _ Shared03.fact393 Shared03.fact391 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact399 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact396 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic21 _ _ _ fact394 fact395 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact397 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact395 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact398 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact401 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact399 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact409 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact400 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact381 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact401 : ¬(DiscreteTopology (sp9)) :=
  propLogic51 _ _ _ Shared03.fact355 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact379 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact403 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic48 _ _ _ Shared03.fact362 Shared02.fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact404 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact391 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact405 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact390 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact406 : CompactSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact335 Shared03.fact303 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact407 : LocallyCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact376 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact408 : SigmaCompactSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact386 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact409 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact410 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic110 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact411 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h950 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition388
  have _h951 : Nonempty Bool := condition389
  propLogic149 _ _ _ Shared03.fact377 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact412 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact413 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic1 _ _ _ Shared03.fact341 Shared03.fact312 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact414 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact415 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic56 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact416 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared03.fact335 Shared03.fact303 Shared03.fact374 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact417 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic51 _ _ _ Shared03.fact357 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact418 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact353 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact419 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact359 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact420 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact351 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact421 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact407 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact422 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact339 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact423 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic48 _ _ _ Shared03.fact384 Shared03.fact328 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact424 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h978 : Nonempty unitInterval := condition133
  have _h979 : Nonempty Bool := condition389
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact425 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h982 : Nonempty unitInterval := condition133
  have _h983 : Nonempty Bool := condition389
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact426 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact427 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact421 Shared03.fact391 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact428 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic21 _ _ _ fact427 fact142 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact429 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact416 Shared02.fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact430 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact431 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic7 _ _ fact424 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact432 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h998 : Nonempty unitInterval := condition133
  have _h999 : Nonempty Bool := condition389
  propLogic170 _ _ _ _ _ Shared02.fact444 Shared02.fact199 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact433 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact434 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact433 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1006 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h1005 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic173 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact402 Shared03.fact303 Shared02.fact426 Shared02.fact191 h1006
    exact h1005
private theorem fact436 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact408 Shared03.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact437 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic153 _ _ _ Shared02.fact411 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact438 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact13 Shared02.fact419 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact439 : TopologyByExample.PathPreconnectedSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact12 Shared01.fact430 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact440 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact36 Shared02.fact431 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval)) :=
  have _h1018 : Nonempty Circle := condition311
  have _h1019 : Nonempty unitInterval := condition133
  propLogic174 _ _ _ Shared01.fact7 («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact442 : ¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval)) :=
  propLogic174 _ _ _ Shared01.fact31 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact443 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval)) :=
  have _h1024 : Nonempty Circle := condition311
  have _h1025 : Nonempty unitInterval := condition133
  propLogic175 _ _ _ Shared03.fact398 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact444 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h1028 : Nonempty Circle := condition311
  have _h1029 : Nonempty unitInterval := condition133
  propLogic175 _ _ _ Shared03.fact394 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact445 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h1032 : Nonempty Circle := condition311
  have _h1033 : Nonempty unitInterval := condition133
  propLogic175 _ _ _ Shared03.fact400 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact446 : ¬(ZeroDimensionalSpace (Circle × unitInterval)) :=
  have _h1036 : Nonempty Circle := condition311
  have _h1037 : Nonempty unitInterval := condition133
  propLogic175 _ _ _ Shared03.fact408 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (unitInterval)))
private theorem fact447 : ¬(TopologyByExample.ScatteredSpace (Circle × unitInterval)) :=
  have _h1040 : Nonempty Circle := condition311
  have _h1041 : Nonempty unitInterval := condition133
  propLogic175 _ _ _ Shared01.fact42 («conditional_rule.product-scattered» (X := (Circle)) (Y := (unitInterval)))
private theorem fact448 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h1044 : Nonempty unitInterval := condition133
  propLogic26 _ _ Shared03.fact367 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact449 : ¬(TopologyByExample.PunctiformSpace (Circle × unitInterval)) :=
  have _h1047 : Nonempty Circle := condition311
  have _h1048 : Nonempty unitInterval := condition133
  propLogic174 _ _ _ Shared03.fact378 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact450 : CountablyCompactSpace Circle :=
  propLogic0 _ _ Shared03.fact334 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact451 : BaireSpace Circle :=
  propLogic1 _ _ _ fact450 Shared03.fact347 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact452 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) :=
  have _h1055 : Nonempty Circle := condition311
  have _h1056 : Nonempty unitInterval := condition133
  propLogic176 _ _ _ _ _ _ _ _ _ _ _ _ _ fact451 Shared03.fact388 Shared03.fact368 Shared02.fact444 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact453 : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic175 _ _ _ Shared01.fact14 («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem fact454 : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogic174 _ _ _ Shared01.fact29 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact455 : CompactSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact334 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact456 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact375 Shared02.fact429 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact457 : SigmaCompactSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact385 Shared02.fact441 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact458 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval)) :=
  propLogic177 _ _ _ Shared01.fact38 Shared01.fact590 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact459 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic175 _ _ _ Shared03.fact368 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
private theorem fact460 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact461 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact462 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact338 Shared02.fact406 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact463 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact345 Shared02.fact439 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact464 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic178 _ _ _ _ _ _ fact462 fact463 fact438 fact456 fact461 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact465 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic6 _ _ fact461 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact466 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h1083 : Nonempty Circle := condition311
  have _h1084 : Nonempty unitInterval := condition133
  propLogic174 _ _ _ Shared01.fact41 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact467 : ¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder) :=
  have _h1087 : Nonempty Circle := condition311
  have _h1088 : Nonempty unitInterval := condition133
  propLogic179 _ _ _ _ _ Shared03.fact334 Shared03.fact366 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact468 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval)) :=
  have _h1091 : Nonempty Circle := condition311
  have _h1092 : Nonempty unitInterval := condition133
  propLogic124 _ _ _ Shared03.fact398 Shared02.fact449 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (unitInterval)))
private theorem fact469 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem fact470 : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogic180 _ _ _ _ _ Shared03.fact344 Shared02.fact428 Shared03.fact375 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact471 : TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic17 _ _ _ fact470 fact455 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × unitInterval)))
private theorem fact472 : TopologyByExample.CountableDimensionalSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared03.fact348 Shared02.fact409 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (unitInterval)))
private theorem fact473 : NormalSpace unitInterval :=
  propLogic0 _ _ Shared02.fact454 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
private theorem fact474 : PerfectlyNormalSpace unitInterval :=
  propLogic0 _ _ Shared02.fact404 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact475 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic3 _ _ fact474 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
private theorem fact476 : NormalSpace (Circle × unitInterval) :=
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact334 Shared03.fact347 Shared03.fact346 fact473 fact475 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact477 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic17 _ _ _ fact476 fact471 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle × unitInterval)))
private theorem fact478 : PreconnectedSpace (sp11) :=
  propLogic65 _ _ Shared02.fact419 Shared02.fact419 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact479 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic65 _ _ Shared01.fact430 Shared01.fact430 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact480 : LocallyConnectedSpace (sp11) :=
  propLogic65 _ _ Shared02.fact431 Shared02.fact431 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact481 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  have _h1117 : Nonempty unitInterval := condition133
  have _h1118 : Nonempty unitInterval := condition133
  propLogic66 _ _ Shared01.fact410 («conditional_rule.product-biconnected-factors» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact482 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic66 _ _ Shared01.fact411 («conditional_rule.product-has-dispersion-point-factors» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact483 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h1123 : Nonempty unitInterval := condition133
  have _h1124 : Nonempty unitInterval := condition133
  propLogic44 _ _ Shared02.fact449 («conditional_rule.product-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact484 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h1127 : Nonempty unitInterval := condition133
  have _h1128 : Nonempty unitInterval := condition133
  propLogic44 _ _ Shared02.fact444 («conditional_rule.product-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact485 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h1131 : Nonempty unitInterval := condition133
  have _h1132 : Nonempty unitInterval := condition133
  propLogic44 _ _ Shared02.fact451 («conditional_rule.product-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1135 : Nonempty unitInterval := condition133
  have _h1136 : Nonempty unitInterval := condition133
  propLogic44 _ _ Shared02.fact458 («conditional_rule.product-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact487 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h1139 : Nonempty unitInterval := condition133
  have _h1140 : Nonempty unitInterval := condition133
  propLogic44 _ _ Shared01.fact593 («conditional_rule.product-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact488 : ¬(DiscreteTopology (sp11)) :=
  have _h1143 : Nonempty unitInterval := condition133
  propLogic26 _ _ Shared02.fact448 («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact489 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  have _h1146 : Nonempty unitInterval := condition133
  have _h1147 : Nonempty unitInterval := condition133
  propLogic66 _ _ Shared02.fact436 («conditional_rule.product-punctiform-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact490 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ Shared02.fact402 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact491 : RegularSpace unitInterval :=
  propLogic0 _ _ Shared02.fact404 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact492 : BaireSpace unitInterval :=
  propLogic1 _ _ _ fact490 fact491 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact493 : ¬(TopologyByExample.HasCountableDispersionSet (sp11)) :=
  have _h1156 : Nonempty unitInterval := condition133
  have _h1157 : Nonempty unitInterval := condition133
  propLogic182 _ _ _ _ _ _ _ fact492 Shared02.fact421 Shared02.fact424 Shared02.fact444 («conditional_rule.product-cds-polish-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact494 : ContractibleSpace (sp11) :=
  propLogic45 _ _ Shared01.fact581 Shared01.fact581 («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact495 : TopologyByExample.FixedPointProperty (sp11) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem fact496 : CompactSpace (sp11) :=
  propLogic65 _ _ Shared02.fact402 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact497 : LocallyCompactSpace (sp11) :=
  propLogic65 _ _ Shared02.fact429 Shared02.fact429 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact498 : SigmaCompactSpace (sp11) :=
  propLogic65 _ _ Shared02.fact441 Shared02.fact441 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact499 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic46 _ _ Shared01.fact590 Shared01.fact590 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact500 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic44 _ _ Shared02.fact424 («conditional_rule.product-has-isolated-point» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact501 : ¬(TopologyByExample.HomogeneousSpace (sp11)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem fact502 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact503 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic65 _ _ Shared02.fact406 Shared02.fact406 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact504 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic65 _ _ Shared02.fact439 Shared02.fact439 (fun _ _ ↦ «conditional_rule.product-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact505 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic178 _ _ _ _ _ _ fact503 fact504 fact478 fact497 fact502 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (sp11)))
private theorem fact506 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact507 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h1182 : Nonempty unitInterval := condition133
  have _h1183 : Nonempty unitInterval := condition133
  propLogic66 _ _ Shared01.fact592 («conditional_rule.product-rigid-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact508 : SecondCountableTopology (sp11) :=
  propLogic65 _ _ Shared02.fact453 Shared02.fact453 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact509 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h1189 : Nonempty unitInterval := condition133
  have _h1190 : Nonempty unitInterval := condition133
  propLogic183 _ _ Shared02.fact449 Shared02.fact449 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := by
  have h1192 : (SecondCountableTopology (sp11)) → (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp11)) := by
    clear * -
    let X : Type _ := sp11
    intro h1 h2
    let : SecondCountableTopology (sp11) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp11))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp11))
  have h1185 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp11)) (∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) (SecondCountableTopology (sp11)) fact508 fact509 h1192
  exact h1185
private theorem fact511 : ¬(TopologyByExample.DimAtMostOneSpace (sp11)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem fact512 : TopologyByExample.CWComplexSpace (sp11) :=
  propLogic184 _ _ _ Shared02.fact428 Shared02.fact428 Shared02.fact429 («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact513 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic17 _ _ _ fact512 fact496 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (sp11)))
private theorem fact514 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic65 _ _ Shared02.fact409 Shared02.fact409 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact515 : NormalSpace (sp11) :=
  propLogic185 _ _ _ _ _ _ Shared02.fact402 fact491 Shared02.fact453 fact473 fact475 («conditional_rule.product-normal-compact-regular-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact516 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic17 _ _ _ fact515 fact513 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition517 : Nonempty TopologyByExample.ClopenDispersionTree.Space := by
  have h1204 : Nonempty TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition518 : Nonempty TopologyByExample.RSWSpace := by
  have h1206 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h1206
private theorem fact519 : ¬(PreconnectedSpace (sp1)) :=
  have _h1205 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition517
  have _h1207 : Nonempty TopologyByExample.RSWSpace := condition518
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact520 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1210 : Nonempty TopologyByExample.ClopenDispersionTree.Space := condition517
  have _h1211 : Nonempty TopologyByExample.RSWSpace := condition518
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact521 : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact522 : TopologyByExample.BiconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact523 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact524 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact525 : T2Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact526 : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) := TopologyByExample.clopenDispersionTree_not_subsingleton
private theorem fact527 : ¬(LocallyConnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic8 _ _ _ _ fact522 fact525 fact526 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact528 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact527 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact529 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact519 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact530 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact529 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact531 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic38 _ _ _ fact522 fact525 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact532 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic48 _ _ _ fact531 Shared03.fact301 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact533 : PreconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact534 : ¬(TotallyDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic9 _ _ _ fact533 fact526 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact535 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact534 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact536 : ¬(TotallySeparatedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic7 _ _ fact534 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact537 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic51 _ _ _ fact536 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact538 : T1Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic3 _ _ fact525 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact539 : T0Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact540 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic15 _ _ _ fact539 fact536 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact541 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact540 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact542 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic16 _ _ _ fact538 fact534 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact543 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic51 _ _ _ fact542 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact544 : ¬(DiscreteTopology TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic12 _ _ _ fact533 fact526 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact545 : ¬(DiscreteTopology (sp1)) :=
  propLogic51 _ _ _ fact544 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact546 : TopologyByExample.PunctiformSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic34 _ _ _ fact525 fact522 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact547 : TopologyByExample.PunctiformSpace (sp1) :=
  propLogic48 _ _ _ fact546 Shared03.fact298 («conditional_rule.sum-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact548 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClopenDispersionTree.Space :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact549 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic48 _ _ _ fact548 Shared03.fact295 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact550 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact520 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact551 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact519 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact552 : ¬(CompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic186 _ _ _ _ fact525 fact522 fact526 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact553 : ¬(CompactSpace (sp1)) :=
  propLogic51 _ _ _ fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact554 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic187 _ _ _ _ fact525 fact522 fact526 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact555 : ¬(LocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact556 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact555 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact557 : ParacompactSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact558 : NormalSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic1 _ _ _ fact557 fact525 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact559 : ¬(SigmaCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic188 _ _ _ _ _ fact525 fact558 fact522 fact526 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact560 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact559 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact561 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact562 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic110 _ _ _ Shared03.fact296 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition563 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := by
  have h1292 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1292
private theorem fact564 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1293 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition563
  have _h1294 : Nonempty TopologyByExample.RSWSpace := condition518
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact533 Shared03.fact294 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact565 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact566 : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact567 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic0 _ _ fact566 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact568 : BaireSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic3 _ _ fact523 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact569 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic189 _ _ _ _ fact521 fact538 fact526 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact570 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic122 _ _ _ _ _ fact533 fact566 fact568 fact569 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact571 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h1307 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := condition563
  have _h1308 : Nonempty TopologyByExample.RSWSpace := condition518
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ fact567 Shared03.fact284 fact533 Shared03.fact294 fact570 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact572 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact565 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact573 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact299 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact574 : SecondCountableTopology (sp1) :=
  propLogic48 _ _ _ fact566 Shared03.fact285 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact575 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic10 _ _ _ fact533 fact527 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact576 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic51 _ _ _ fact575 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1321 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1314 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact574 fact576 h1321
  exact h1314
private theorem fact578 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact293 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact579 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact292 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact580 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact287 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact581 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic50 _ _ _ Shared03.fact286 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact582 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic48 _ _ _ fact523 Shared03.fact280 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact583 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic48 _ _ _ fact567 Shared03.fact284 («conditional_rule.sum-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact584 : ¬(PreconnectedSpace (sp5)) :=
  have _h1335 : Nonempty ℝ := condition76
  have _h1336 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact585 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1339 : Nonempty ℝ := condition76
  have _h1340 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact586 : LocallyConnectedSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact112 fact137 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact587 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact584 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact588 : T1Space (sp5) :=
  propLogic58 _ _ _ Shared03.fact174 fact427 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact589 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic57 _ _ _ fact142 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact590 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic21 _ _ _ fact588 fact589 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact591 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic57 _ _ _ fact144 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact592 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic57 _ _ _ fact146 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic57 _ _ _ fact148 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact594 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic57 _ _ _ fact150 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact595 : ¬(DiscreteTopology (sp5)) :=
  propLogic57 _ _ _ fact152 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact596 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic57 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact597 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic58 _ _ _ Shared03.fact172 fact429 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact598 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact585 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact599 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact584 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact600 : ¬(CompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact601 : LocallyCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact109 fact165 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact602 : SigmaCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact134 fact252 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact603 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic57 _ _ _ fact161 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact604 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic62 _ _ _ fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact605 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact99 fact163 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact606 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact605 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact607 : SecondCountableTopology (sp5) :=
  propLogic58 _ _ _ Shared03.fact117 fact258 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact608 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic152 _ _ _ Shared02.fact434 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (Bool)))
private theorem fact609 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic57 _ _ _ fact608 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact610 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic109 _ _ _ fact607 fact609 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact611 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact606 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact612 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic97 _ _ _ fact172 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact613 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1397 : Nonempty TopologyByExample.IntervalTwoPoints.Space := condition134
  propLogic167 _ _ _ _ _ Shared03.fact96 Shared03.fact106 fact174 Shared03.fact85 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact614 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic58 _ _ _ Shared03.fact91 fact436 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact615 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact170 fact437 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact616 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact171 fact268 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact617 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact92 fact270 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact618 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact175 fact272 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact619 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact88 fact181 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact620 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact131 fact168 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact2, fact5, fact9, fact13, fact15, fact17, fact19, fact21, fact25, fact30, fact31, fact34, fact35, fact37, fact38, fact39, fact40, fact41, fact44, fact46, fact48, fact49, fact57, fact58, fact60, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact2) (dec_true fact5) (dec_false fact9) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact25) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact55, fact69⟩, realises7⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact71, fact73, fact75, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact105, fact106, fact108, fact110, fact112, fact113, fact119, fact120, fact122, fact124, fact123, fact126, fact127, fact128, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact71) (dec_true fact73) (dec_true fact75) (dec_false fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_true fact100) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact119) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact123) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact117, fact131⟩, realises8⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact135, fact136, fact138, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact153, fact155, fact140, fact156, fact157, fact158, fact159, fact160, fact162, fact164, fact166, fact167, fact170, fact171, fact173, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact135) (dec_false fact136) (dec_true fact138) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact140) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_true fact164) (dec_false fact166) (dec_false fact167) (dec_false fact170) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact182, fact183⟩, realises24⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact189, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact209, fact210, fact211, fact215, fact214, fact216, fact218, fact220, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact189) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_true fact218) (dec_true fact220) (dec_true fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact227, fact228⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact70, fact72, fact74, fact78, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact207, fact229, fact107, fact109, fact230, fact231, fact208, fact232, fact121, fact233, fact213, fact125, fact217, fact219, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact70) (dec_true fact72) (dec_true fact74) (dec_false fact78) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_true fact99) (dec_false fact101) (dec_false fact103) (dec_true fact207) (dec_true fact229) (dec_false fact107) (dec_false fact109) (dec_false fact230) (dec_false fact231) (dec_false fact208) (dec_false fact232) (dec_false fact121) (dec_false fact233) (dec_false fact213) (dec_false fact125) (dec_true fact217) (dec_true fact219) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact116, fact130⟩, realises76⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact235, fact236, fact237, fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact239, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact256, fact257, fact262, fact263, fact264, fact266, fact265, fact267, fact269, fact271, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact239) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact266) (dec_false fact265) (dec_false fact267) (dec_true fact269) (dec_true fact271) (dec_true fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact274, fact275⟩, realises81⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact277, fact278, fact279, fact280, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact281, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact304, fact303, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact281) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact304) (dec_false fact303) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact309, fact310⟩, realises83⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact334, fact335, fact338, fact339, fact340, fact341, fact342, fact345, fact346, fact347, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact334) (dec_false fact335) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact350, fact351⟩, realises108⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact352, fact353, fact354, fact355, fact358, fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact374, fact375, fact376, fact377, fact378, fact381, fact380, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact358) (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_true fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact381) (dec_false fact380) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact386, fact387⟩, realises133⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact390, fact391, fact392, fact393, fact396, fact395, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact396) (dec_false fact395) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_true fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact422, fact423⟩, realises148⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact424, fact425, fact137, fact426, fact428, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact429, fact430, fact431, fact174, fact165, fact252, fact161, fact163, fact432, fact433, fact169, fact434, fact172, fact435, fact436, fact437, fact268, fact270, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact424) (dec_false fact425) (dec_true fact137) (dec_false fact426) (dec_false fact428) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_true fact174) (dec_true fact165) (dec_true fact252) (dec_false fact161) (dec_true fact163) (dec_false fact432) (dec_false fact433) (dec_false fact169) (dec_false fact434) (dec_false fact172) (dec_true fact435) (dec_true fact436) (dec_true fact437) (dec_true fact268) (dec_true fact270) (dec_true fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact181, fact168⟩, realises173⟩
-- 1110000000000001110000000000111: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × unitInterval)) ∧ (LocallyConnectedSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallySeparatedSpace (Circle × unitInterval))) ∧ (¬(ZeroDimensionalSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × unitInterval))) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval))) ∧ (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (CompactSpace (Circle × unitInterval)) ∧ (LocallyCompactSpace (Circle × unitInterval)) ∧ (SigmaCompactSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval)) := ⟨fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact464, fact465, fact466, fact467, fact468, fact469, fact471, fact472, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  Core.mk_realises 1879277575 (dec_true fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact471) (dec_true fact472) (dec_true fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, ⟨fact462, fact463⟩, realises191⟩
-- 1110000000000111110000000000111: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (PreconnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (unitInterval × unitInterval)) ∧ (LocallyConnectedSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval × unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval × unitInterval))) ∧ (¬(DiscreteTopology (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (unitInterval × unitInterval))) ∧ (ContractibleSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (CompactSpace (unitInterval × unitInterval)) ∧ (LocallyCompactSpace (unitInterval × unitInterval)) ∧ (SigmaCompactSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval × unitInterval))) ∧ (¬(∃ o : LinearOrder (unitInterval × unitInterval), @OrderTopology (unitInterval × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval × unitInterval)) := ⟨fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact505, fact506, fact507, fact510, fact509, fact511, fact513, fact514, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  Core.mk_realises 1879302151 (dec_true fact478) (dec_true fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact510) (dec_false fact509) (dec_false fact511) (dec_true fact513) (dec_true fact514) (dec_true fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  ⟨(unitInterval × unitInterval), inferInstance, ⟨fact503, fact504⟩, realises192⟩
-- 0000010000011000000100000000000: sum(clopen-dispersion-tree, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(PreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨fact519, fact520, fact528, fact529, fact530, fact532, fact535, fact537, fact541, fact543, fact545, fact547, fact549, fact550, fact551, fact553, fact556, fact560, fact561, fact562, fact564, fact565, fact571, fact572, fact573, fact577, fact576, fact578, fact579, fact580, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (530464 : Nat).testBit i.val) :=
  Core.mk_realises 530464 (dec_false fact519) (dec_false fact520) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact532) (dec_false fact535) (dec_false fact537) (dec_false fact541) (dec_false fact543) (dec_false fact545) (dec_true fact547) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact553) (dec_false fact556) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact564) (dec_false fact565) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact577) (dec_false fact576) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨fact582, fact583⟩, realises204⟩
-- 0010000000001000110100000011111: sum(real-line, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) := ⟨fact584, fact585, fact586, fact587, fact590, fact589, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  Core.mk_realises 2081099780 (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_false fact590) (dec_false fact589) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617) (dec_true fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact619, fact620⟩, realises213⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
