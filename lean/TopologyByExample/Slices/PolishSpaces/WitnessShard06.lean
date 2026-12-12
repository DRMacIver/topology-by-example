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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RationalTangentDisc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
import TopologyByExample.Theorems.EarringArcs
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
import TopologyByExample.Theorems.SineCurveArcs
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp1 := (TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp2 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp3 := ℕ → (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp4 := (Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp5 := (Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp6 := (ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
private theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
private theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3 : PreconnectedSpace (sp1) :=
  propLogic21 _ _ _ fact2 Shared00.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic21 _ _ _ fact1 Shared00.fact316 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact5 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := by
  have h10 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.RigidRealPower := by
  have h12 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h12
private theorem fact8 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h11 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact10 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h17 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic120 _ _ _ fact10 Shared00.fact339 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic38 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h25 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h26 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact13 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h31 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h32 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact20 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact21 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic44 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h47 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h48 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic10 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic51 _ _ _ fact23 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact26 : ¬(DiscreteTopology (sp1)) :=
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic112 _ _ fact25 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic121 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact30 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact31 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact32 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact33 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic64 _ _ _ _ fact2 fact33 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact35 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h78 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h79 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ _ _ fact30 fact33 fact34 Shared00.fact344 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(ContractibleSpace (sp1)) :=
  propLogic51 _ _ _ fact9 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem fact38 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic121 _ _ _ fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(CompactSpace (sp1)) :=
  have _h86 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h87 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic45 _ _ _ Shared00.fact310 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(LocallyCompactSpace (sp1)) :=
  have _h90 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h91 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic77 _ _ _ Shared00.fact335 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(SigmaCompactSpace (sp1)) :=
  have _h94 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h95 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic45 _ _ _ Shared00.fact309 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem fact43 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h101 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic16 _ _ fact43 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic62 _ _ _ fact44 Shared00.fact337 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h108 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h109 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic45 _ _ _ Shared00.fact346 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic123 _ _ _ fact47 fact45 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact50 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic25 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact53 : SecondCountableTopology (sp1) :=
  propLogic21 _ _ _ fact52 Shared00.fact322 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic21 _ _ _ fact29 Shared00.fact311 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact55 : BaireSpace (sp1) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact3 fact53 fact55 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact59 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h131 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h132 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic121 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h136 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h135 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic104 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact1 fact19 h136
  exact h135
private theorem fact61 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h137 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h138 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic125 _ _ _ _ _ fact42 fact60 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h141 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h142 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic120 _ _ _ fact13 Shared00.fact340 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h145 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h146 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic77 _ _ _ Shared00.fact329 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h149 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h150 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic77 _ _ _ Shared00.fact328 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h153 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h154 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic77 _ _ _ Shared00.fact324 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h157 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h158 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic77 _ _ _ Shared00.fact323 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact68 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact69 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic33 _ _ _ fact31 fact68 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic21 _ _ _ fact69 Shared00.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact71 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact72 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact71 («conditional_rule.countable-power-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  propLogic3 _ _ fact73 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact75 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact76 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic223 _ _ _ fact75 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact77 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact78 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact79 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact80 : T1Space (sp3) :=
  propLogic1 _ _ fact79 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic3 _ _ fact81 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact83 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic2 _ _ _ fact80 fact82 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact84 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact85 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic26 _ _ _ fact84 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact86 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact87 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic3 _ _ fact84 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact88 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic3 _ _ fact88 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact90 : ¬(IndiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact91 : ¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic44 _ _ _ fact71 fact90 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic3 _ _ fact91 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact93 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact94 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic7 _ _ fact94 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact96 : ¬(DiscreteTopology (sp3)) :=
  propLogic7 _ _ fact94 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact98 : ¬(ContractibleSpace (sp3)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact99 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact100 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact99 fact94 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic11 _ _ _ _ fact100 («conditional_rule.countable-power-polish-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact102 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact103 : CompactSpace (sp3) :=
  propLogic1 _ _ fact102 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact104 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact105 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact106 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic21 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact107 : LocallyCompactSpace (sp3) :=
  propLogic13 _ _ _ fact106 fact102 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact108 : SigmaCompactSpace (sp3) :=
  propLogic15 _ _ fact102 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact109 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic15 _ _ fact102 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact110 : ¬(Subsingleton (sp3)) :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp3)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic103 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h235 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h235
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  have _h236 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition112
  propLogic27 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact114 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact115 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact116 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact117 : TopologyByExample.BihomogeneousSpace (sp3) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic21 _ _ _ fact77 fact105 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic1 _ _ fact118 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact120 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact121 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact122 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic1 _ _ fact121 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic68 _ _ _ _ _ _ fact119 fact122 fact72 fact107 fact76 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (sp3)))
private theorem fact124 : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) :=
  propLogic128 _ _ fact99 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h259 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition112
  propLogic28 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h262 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (PreconnectedSpace (sp3)) → (LocallyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : PreconnectedSpace (sp3) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp3))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp3))
  have h261 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic72 (PreconnectedSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (LocallyConnectedSpace (sp3)) fact72 fact76 h262
  exact h261
private theorem fact127 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic226 _ _ _ fact84 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact128 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic36 _ _ _ _ _ fact78 fact81 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp3)))
private theorem fact130 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic35 _ _ _ _ _ fact78 fact81 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact131 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic227 _ _ _ _ _ fact78 fact81 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition132 : Nonempty TopologyByExample.DisjointCubes := by
  have h274 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h276 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h276
private theorem fact134 : ¬(PreconnectedSpace (sp2)) :=
  have _h275 : Nonempty TopologyByExample.DisjointCubes := condition132
  have _h277 : Nonempty TopologyByExample.RationalTangentDisc := condition133
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact135 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h280 : Nonempty TopologyByExample.DisjointCubes := condition132
  have _h281 : Nonempty TopologyByExample.RationalTangentDisc := condition133
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : LocallyConnectedSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact493 Shared03.fact320 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic51 _ _ _ Shared01.fact98 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact116 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact112 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact117 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact113 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(DiscreteTopology (sp2)) :=
  propLogic51 _ _ _ Shared01.fact96 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact108 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact147 : ¬(ContractibleSpace (sp2)) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact148 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact149 : ¬(CompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact87 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact150 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic45 _ _ _ Shared03.fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact151 : SigmaCompactSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact503 Shared03.fact348 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact498 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic62 _ _ _ Shared03.fact478 Shared03.fact415 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h320 : Nonempty TopologyByExample.DisjointCubes := condition132
  have _h321 : Nonempty TopologyByExample.RationalTangentDisc := condition133
  propLogic228 _ _ _ _ _ Shared03.fact491 Shared03.fact315 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact156 : SecondCountableTopology (sp2) :=
  propLogic48 _ _ _ Shared03.fact476 Shared03.fact342 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic45 _ _ _ Shared03.fact420 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic103 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic121 _ _ _ Shared01.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic51 _ _ _ Shared01.fact97 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h338 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h335 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact156 fact161 h338
  exact h335
private theorem fact163 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact485 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic51 _ _ _ Shared03.fact484 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact481 Shared03.fact409 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact509 Shared03.fact426 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact474 Shared03.fact273 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic48 _ _ _ Shared03.fact477 Shared03.fact341 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h353 : Nonempty TopologyByExample.DisjointCubes := condition132
  let : Nonempty TopologyByExample.DisjointCubes := h353
  have h352 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h352
private theorem fact170 : ¬(PreconnectedSpace (sp0)) :=
  have _h354 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition169
  have _h355 : Nonempty TopologyByExample.RationalTangentDisc := condition133
  propLogic79 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact171 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h358 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition169
  have _h359 : Nonempty TopologyByExample.RationalTangentDisc := condition133
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : LocallyConnectedSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact495 Shared03.fact320 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact174 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic45 _ _ _ Shared03.fact413 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact306 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact424 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact425 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact427 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact423 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(DiscreteTopology (sp0)) :=
  propLogic45 _ _ _ Shared03.fact305 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact421 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact184 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact185 : ¬(CompactSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact186 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact315 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : SigmaCompactSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact505 Shared03.fact348 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact324 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic170 _ _ _ Shared03.fact490 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic171 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact490 Shared03.fact305 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact192 : SecondCountableTopology (sp0) :=
  propLogic48 _ _ _ Shared03.fact500 Shared03.fact342 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact420 («conditional_rule.sum-open-orbits» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic103 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact191 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic77 _ _ _ Shared03.fact422 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic45 _ _ _ Shared03.fact411 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h414 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h411 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact192 fact197 h414
  exact h411
private theorem fact199 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic45 _ _ _ Shared03.fact410 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic51 _ _ _ Shared03.fact487 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact483 Shared03.fact409 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact515 Shared03.fact426 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact475 Shared03.fact273 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic48 _ _ _ Shared03.fact501 Shared03.fact341 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic72 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact206 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h431 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic44 _ _ _ fact42 fact9 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact207 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic229 _ _ _ _ fact1 fact19 fact206 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (h3 := h3))
private theorem fact208 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem fact209 : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact210 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic21 _ _ _ fact209 fact43 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact213 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic38 _ _ _ fact2 fact211 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic103 _ _ _ fact52 fact213 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact217 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic69 _ _ _ _ _ fact67 fact209 fact33 fact208 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact218 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact219 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic70 _ _ _ _ fact218 fact52 fact209 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact220 : NormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic25 _ _ _ fact42 fact32 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact221 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic33 _ _ _ fact220 fact218 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact222 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact223 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact224 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact225 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact226 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact227 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact228 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic104 _ _ _ fact224 fact228 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic30 _ _ _ fact225 fact228 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact232 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic44 _ _ _ fact223 fact228 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact233 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact234 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact235 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact236 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact237 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic75 _ _ _ _ _ fact234 fact236 fact235 fact227 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic23 _ _ _ fact224 fact228 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact231 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact240 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact241 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact242 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact243 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact244 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact245 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic21 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact246 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nonempty TopologyByExample.HawaiianEarring := by
  have h491 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h491
private theorem fact248 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  have _h492 : Nonempty TopologyByExample.HawaiianEarring := condition247
  propLogic16 _ _ fact244 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact249 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact250 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h498 : Nonempty TopologyByExample.HawaiianEarring := condition247
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact251 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic64 _ _ _ _ fact223 fact249 fact250 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact252 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact253 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact254 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact255 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact256 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic25 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact257 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogic38 _ _ _ fact223 fact252 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic103 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact261 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact262 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic69 _ _ _ _ _ fact246 fact243 fact249 fact240 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact263 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact264 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic70 _ _ _ _ fact263 fact256 fact243 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact265 : NormalSpace TopologyByExample.HawaiianEarring :=
  propLogic25 _ _ _ fact234 fact236 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact266 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic33 _ _ _ fact265 fact263 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact267 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic21 _ _ _ fact235 fact244 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact268 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact269 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact270 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact271 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ _ fact120 fact271 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact273 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact274 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact275 : ¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact276 : SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h544 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h544
private theorem fact278 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) :=
  have _h545 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition277
  propLogic16 _ _ fact105 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ _ fact115 fact273 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact280 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic68 _ _ _ _ _ _ fact118 fact121 fact71 fact106 fact75 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact281 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact282 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := by
  have h556 : (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) → (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DyadicSolenoid.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
  have h555 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := propLogic72 (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) fact71 fact75 h556
  exact h555
private theorem fact285 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
private theorem fact286 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
private theorem fact287 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact288 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic70 _ _ _ _ fact287 fact120 fact104 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact289 : NormalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic25 _ _ _ fact102 fact78 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact290 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic33 _ _ _ fact289 fact287 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact291 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic72 _ _ _ Shared01.fact121 Shared01.fact136 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact293 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact294 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ _ fact293 Shared01.fact136 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact295 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ Shared01.fact129 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h574 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h574
private theorem fact297 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h575 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  propLogic25 _ _ _ Shared01.fact128 Shared01.fact129 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact300 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared01.fact139 Shared01.fact125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact301 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic124 _ _ _ _ _ Shared01.fact128 Shared01.fact147 fact300 fact298 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact302 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact303 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact304 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact129 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact305 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h591 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h590 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic0 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact303 h591
    exact h590
private theorem fact307 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic20 _ _ _ _ Shared01.fact147 fact306 Shared01.fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition308 : Nonempty (ℕ → ℕ) := by
  have h594 : Nonempty (ℕ → ℕ) := inferInstance
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition309 : Nonempty ℝ := by
  have h598 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty (ℝ ⊕ ℝ) := by
  have h599 : Nonempty ℝ := condition309
  let : Nonempty ℝ := h599
  have h597 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h600 : Nonempty (ℝ ⊕ ℝ) := condition310
  let : Nonempty (ℝ ⊕ ℝ) := h600
  have h596 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h596
private theorem fact312 : ¬(PreconnectedSpace (sp6)) :=
  have _h595 : Nonempty (ℕ → ℕ) := condition308
  have _h601 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition311
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact313 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h604 : Nonempty (ℕ → ℕ) := condition308
  have _h605 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition311
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact314 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact315 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact316 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact232 Shared01.fact232 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact317 : T1Space (sp6) :=
  propLogic78 _ _ _ Shared03.fact34 fact316 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact236 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact319 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic60 _ _ _ fact318 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact320 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ _ fact317 fact319 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact321 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact234 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact322 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic60 _ _ _ fact321 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact323 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact238 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact324 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic60 _ _ _ fact323 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact325 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact244 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic60 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact327 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact328 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact329 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact225 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact330 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic60 _ _ _ fact329 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact331 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact205 Shared01.fact205 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact332 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic78 _ _ _ Shared03.fact44 fact331 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact333 : ¬(ContractibleSpace (sp6)) :=
  propLogic5 _ _ fact313 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact334 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact335 : ¬(CompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact336 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact337 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact223 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact339 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic60 _ _ _ fact338 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact340 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic232 _ _ Shared01.fact216 Shared01.fact216 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact341 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic81 _ _ _ Shared03.fact45 fact340 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact342 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact221 Shared01.fact221 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact343 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h666 : Nonempty (ℕ → ℕ) := condition308
  have _h667 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition311
  propLogic139 _ _ _ Shared03.fact48 fact342 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact344 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact345 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic233 _ _ Shared01.fact195 Shared01.fact195 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact346 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact24 fact345 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact347 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact348 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic114 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h681 : (((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ ⊕ ℝ
      let Y : Type _ := ℝ ⊕ ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)))
    have h680 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic234 (CompactSpace (ℝ ⊕ ℝ)) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) Shared01.fact218 Shared01.fact218 Shared01.fact192 Shared01.fact192 h681
    exact h680
private theorem fact350 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact192 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h684 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))
    have h679 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic235 (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared03.fact46 fact349 Shared03.fact3 fact350 h684
    exact h679
private theorem fact352 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact201 Shared01.fact201 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact353 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic78 _ _ _ Shared03.fact35 fact352 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact354 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact200 Shared01.fact200 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact355 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact30 fact354 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact356 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact203 Shared01.fact203 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact357 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact36 fact356 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact358 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact198 Shared01.fact198 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact359 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact25 fact358 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact241 Shared01.fact241 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact361 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact56 fact360 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact362 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact194 Shared01.fact194 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact6 fact362 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact364 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared01.fact228 Shared01.fact228 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact365 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic78 _ _ _ Shared03.fact19 fact364 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition366 : Nonempty (ℕ → Bool) := by
  have h714 : Nonempty (ℕ → Bool) := inferInstance
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition367 : Nonempty Bool := by
  have h717 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h717
  have h716 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h717
    exact (inferInstance))
  exact h716
private theorem fact368 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h715 : Nonempty (ℕ → Bool) := condition366
  have _h718 : Nonempty Bool := condition367
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact369 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h721 : Nonempty (ℕ → Bool) := condition366
  have _h722 : Nonempty Bool := condition367
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact370 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact368 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact371 : T1Space ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact165 Shared03.fact164 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic117 _ _ _ Shared00.fact40 Shared02.fact23 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact373 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic103 _ _ _ fact371 fact372 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact374 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact240 Shared03.fact239 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact375 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact237 Shared03.fact236 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact376 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared00.fact67 Shared02.fact44 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact377 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact158 Shared03.fact157 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared03.fact230 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact379 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared03.fact171 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact380 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared00.fact50 Shared02.fact34 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact381 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact213 Shared02.fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact382 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact383 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact384 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared03.fact224 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact385 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h755 : Nonempty (ℕ → Bool) := condition366
  have _h756 : Nonempty Bool := condition367
  propLogic139 _ _ _ Shared03.fact221 Shared03.fact494 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact386 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact385 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact387 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact386 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact388 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic114 _ _ _ Shared03.fact228 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h765 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h764 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic159 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact156 Shared03.fact155 Shared03.fact197 Shared02.fact25 h765
    exact h764
private theorem fact390 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact151 Shared03.fact183 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact391 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared02.fact359 Shared03.fact512 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact392 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared02.fact364 Shared03.fact513 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact393 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared03.fact152 Shared03.fact482 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact394 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic78 _ _ _ Shared02.fact403 Shared03.fact514 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic5 _ _ Shared03.fact220 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact396 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic4 _ _ fact395 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
private theorem fact397 : Subsingleton Empty := inferInstance
private theorem fact398 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact399 : PreconnectedSpace Empty :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact400 : TopologyByExample.ArcConnectedSpace Empty :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (Empty)))
private theorem fact401 : TopologyByExample.PathPreconnectedSpace Empty :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Empty)))
private theorem fact402 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact403 : LocallyConnectedSpace Empty :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Empty)))
private theorem fact404 : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
private theorem fact405 : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
private theorem fact406 : TopologyByExample.TotallyPathDisconnectedSpace Empty :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Empty)))
private theorem fact407 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact408 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact410 : TotallyDisconnectedSpace Empty :=
  propLogic236 _ _ _ _ fact407 fact408 fact409 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem fact411 : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
private theorem fact412 : ZeroDimensionalSpace Empty :=
  propLogic32 _ _ _ fact407 fact411 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (Empty)))
private theorem fact413 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact414 : T0Space Empty :=
  propLogic6 _ _ fact413 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact415 : TotallySeparatedSpace Empty :=
  propLogic29 _ _ _ fact412 fact414 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Empty)))
private theorem fact416 : DiscreteTopology Empty :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact417 : TopologyByExample.ScatteredSpace Empty :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Empty)))
private theorem fact418 : TopologyByExample.HasCountableDispersionSet Empty :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Empty)))
private theorem fact419 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact420 : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem fact421 : Finite Empty :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact422 : CompactSpace Empty :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact423 : LocallyCompactSpace Empty :=
  propLogic29 _ _ _ fact403 fact407 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (Empty)))
private theorem fact424 : SigmaCompactSpace Empty :=
  propLogic6 _ _ fact422 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Empty)))
private theorem fact425 : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ
private theorem fact426 : ¬(TopologyByExample.HasIsolatedPoint Empty) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Empty)))
private theorem fact427 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact428 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h819 : (DiscreteTopology Empty) → (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) := by
      clear * -
      let X : Type _ := Empty
      intro h1
      let : DiscreteTopology Empty := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have h818 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := propLogic6 (DiscreteTopology Empty) (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) fact416 h819
    exact h818
private theorem fact430 : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact431 : TopologyByExample.FiniteDimensionalSpace Empty :=
  propLogic6 _ _ fact430 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Empty)))
private theorem fact432 : TopologyByExample.CountableDimensionalSpace Empty :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Empty)))
private theorem fact433 : ParacompactSpace Empty :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (Empty)))
private theorem fact434 : T2Space Empty :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact435 : NormalSpace Empty :=
  propLogic21 _ _ _ fact433 fact434 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (Empty)))
private theorem fact436 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty :=
  propLogic33 _ _ _ fact435 fact431 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Empty)))
private theorem fact437 : TopologicalSpace.IsCompletelyMetrizableSpace Empty :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Empty)))
private theorem fact438 : SecondCountableTopology Empty :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Empty)))
private theorem fact439 : TopologicalSpace.SeparableSpace Empty :=
  propLogic6 _ _ fact438 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition440 : Nonempty ℕ := by
  have h845 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h845
  have h844 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h845
    exact (inferInstance))
  exact h844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h843 : Nonempty (ℕ → Bool) := condition366
  let : Nonempty (ℕ → Bool) := h843
  have h846 : Nonempty ℕ := condition440
  let : Nonempty ℕ := h846
  have h842 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h842
private theorem fact442 : ¬(PreconnectedSpace (sp4)) :=
  have _h841 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h847 : Nonempty ((ℕ → Bool) × (ℕ)) := condition441
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact443 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h850 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h851 : Nonempty ((ℕ → Bool) × (ℕ)) := condition441
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact444 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic60 _ _ _ Shared03.fact222 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact445 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic5 _ _ fact442 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact446 : T1Space (sp4) :=
  propLogic78 _ _ _ Shared01.fact134 Shared03.fact210 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact143 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact449 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact150 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact450 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact151 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact451 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact452 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact146 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact453 : ¬(DiscreteTopology (sp4)) :=
  propLogic61 _ _ _ fact294 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact454 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact144 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact455 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic78 _ _ _ fact295 Shared03.fact214 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact456 : ¬(ContractibleSpace (sp4)) :=
  propLogic5 _ _ fact443 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact457 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact458 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact122 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact459 : LocallyCompactSpace (sp4) :=
  propLogic78 _ _ _ Shared01.fact140 Shared03.fact219 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact460 : SigmaCompactSpace (sp4) :=
  propLogic78 _ _ _ Shared01.fact149 Shared03.fact234 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact461 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared01.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact462 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic81 _ _ _ Shared01.fact137 Shared03.fact215 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact463 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h892 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h893 : Nonempty ((ℕ → Bool) × (ℕ)) := condition441
  propLogic237 _ _ _ Shared01.fact141 Shared03.fact222 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact464 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ fact463 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact465 : SecondCountableTopology (sp4) :=
  propLogic78 _ _ _ Shared01.fact147 Shared03.fact209 («conditional_rule.sum-second-countable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact466 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic38 _ _ _ Shared01.fact128 fact298 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact467 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic61 _ _ _ fact466 («conditional_rule.sum-open-orbits» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact468 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic103 _ _ _ fact465 fact467 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact469 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic5 _ _ fact464 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact470 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic114 _ _ _ Shared01.fact145 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h910 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)))
    have h909 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic235 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact303 Shared03.fact216 Shared01.fact122 Shared03.fact195 h910
    exact h909
private theorem fact472 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic78 _ _ _ Shared01.fact129 Shared03.fact211 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact473 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic78 _ _ _ fact304 Shared03.fact207 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact474 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic78 _ _ _ fact305 Shared03.fact212 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact475 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic78 _ _ _ Shared01.fact130 Shared03.fact203 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact476 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic78 _ _ _ fact307 Shared03.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact477 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic78 _ _ _ Shared01.fact126 Shared03.fact196 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact478 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic78 _ _ _ Shared01.fact148 Shared03.fact232 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact479 : ¬(PreconnectedSpace (sp5)) :=
  have _h926 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h927 : Nonempty (ℕ → ℕ) := condition308
  propLogic79 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact480 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h930 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h931 : Nonempty (ℕ → ℕ) := condition308
  propLogic79 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact481 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact482 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic5 _ _ fact479 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact483 : T1Space (sp5) :=
  propLogic48 _ _ _ Shared01.fact134 Shared03.fact34 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact484 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact143 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact485 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic2 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact486 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact150 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact487 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact151 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact152 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact489 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact490 : ¬(DiscreteTopology (sp5)) :=
  propLogic45 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact491 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact144 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact492 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic48 _ _ _ fact295 Shared03.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact493 : ¬(ContractibleSpace (sp5)) :=
  propLogic5 _ _ fact480 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact494 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact495 : ¬(CompactSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact496 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact497 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic45 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact498 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic51 _ _ _ Shared01.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact499 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic62 _ _ _ Shared01.fact137 Shared03.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact500 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h972 : Nonempty (Set.Ico (0 : ℝ) 1) := condition296
  have _h973 : Nonempty (ℕ → ℕ) := condition308
  propLogic224 _ _ _ Shared01.fact141 Shared03.fact48 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact501 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ fact500 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact502 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ Shared01.fact148 Shared03.fact19 Shared01.fact140 Shared03.fact22 fact301 («conditional_rule.sum-lc-nlc-symmetry» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact503 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ fact501 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact504 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic77 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h984 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := ℕ → ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h983 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic238 (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) fact303 Shared03.fact46 Shared01.fact122 Shared03.fact3 h984
    exact h983
private theorem fact506 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic48 _ _ _ Shared01.fact129 Shared03.fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact507 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic48 _ _ _ fact304 Shared03.fact30 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact508 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic48 _ _ _ fact305 Shared03.fact36 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact509 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic48 _ _ _ Shared01.fact130 Shared03.fact25 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact510 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic48 _ _ _ fact307 Shared03.fact56 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact511 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic48 _ _ _ Shared01.fact126 Shared03.fact6 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact512 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic48 _ _ _ Shared01.fact148 Shared03.fact19 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨fact3, fact4, fact8, fact11, fact12, fact14, fact16, fact18, fact22, fact24, fact26, fact28, fact35, fact36, fact38, fact39, fact40, fact41, fact45, fact46, fact48, fact49, fact56, fact57, fact59, fact61, fact62, fact63, fact64, fact65, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact3) (dec_true fact4) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact54, fact70⟩, realises2⟩
-- 1000000000000001110011010000000: countable-power(dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (PreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (CompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (LocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact72, fact74, fact76, fact83, fact86, fact82, fact87, fact89, fact92, fact95, fact96, fact97, fact85, fact98, fact101, fact103, fact107, fact108, fact111, fact113, fact116, fact117, fact123, fact124, fact125, fact126, fact127, fact129, fact128, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (ℕ → (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  Core.mk_realises 11763713 (dec_true fact72) (dec_false fact74) (dec_false fact76) (dec_false fact83) (dec_false fact86) (dec_false fact82) (dec_false fact87) (dec_false fact89) (dec_false fact92) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact85) (dec_false fact98) (dec_false fact101) (dec_true fact103) (dec_true fact107) (dec_true fact108) (dec_false fact111) (dec_false fact113) (dec_true fact116) (dec_true fact117) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact128) (dec_false fact130) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨fact119, fact122⟩, realises47⟩
-- 0010000000000000010000000000011: sum(disjoint-cubes, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact134, fact135, fact136, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact138, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact158, fact159, fact160, fact162, fact161, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  Core.mk_realises 1610743812 (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact138) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_true fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact167, fact168⟩, realises60⟩
-- 0010000000000000010100000000011: sum(sum(disjoint-cubes, finite-discrete), rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact170, fact171, fact172, fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact174, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact194, fact195, fact196, fact198, fact197, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  Core.mk_realises 1611268100 (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact174) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_true fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact203, fact204⟩, realises66⟩
-- 1100000000001001110000000001111: extended-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (CompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) := ⟨fact2, fact1, fact5, fact205, fact207, fact13, fact15, fact17, fact21, fact23, fact25, fact27, fact208, fact9, fact37, fact42, fact210, fact67, fact44, fact34, fact211, fact212, fact214, fact215, fact58, fact60, fact216, fact217, fact218, fact219, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (TopologyByExample.ExtendedTopologistsSineCurve) = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  Core.mk_realises 2013499395 (dec_true fact2) (dec_true fact1) (dec_false fact5) (dec_false fact205) (dec_false fact207) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_true fact208) (dec_false fact9) (dec_false fact37) (dec_true fact42) (dec_true fact210) (dec_true fact67) (dec_false fact44) (dec_false fact34) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact58) (dec_false fact60) (dec_false fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_true fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ExtendedTopologistsSineCurve), inferInstance, ⟨fact29, fact69⟩, realises118⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact223, fact222, fact226, fact229, fact230, fact231, fact232, fact233, fact237, fact238, fact228, fact239, fact240, fact241, fact242, fact234, fact245, fact246, fact248, fact251, fact252, fact253, fact258, fact259, fact260, fact227, fact261, fact262, fact263, fact264, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact223) (dec_true fact222) (dec_true fact226) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact237) (dec_false fact238) (dec_false fact228) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_true fact234) (dec_true fact245) (dec_true fact246) (dec_false fact248) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact227) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact267, fact268⟩, realises120⟩
-- 1000000000000001110011010001111: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) := ⟨fact71, fact73, fact75, fact93, fact269, fact81, fact84, fact88, fact91, fact272, fact273, fact274, fact270, fact275, fact100, fact102, fact106, fact276, fact278, fact279, fact115, fact114, fact280, fact99, fact283, fact284, fact285, fact286, fact287, fact288, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  Core.mk_realises 2025029633 (dec_true fact71) (dec_false fact73) (dec_false fact75) (dec_false fact93) (dec_false fact269) (dec_false fact81) (dec_false fact84) (dec_false fact88) (dec_false fact91) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact270) (dec_false fact275) (dec_false fact100) (dec_true fact102) (dec_true fact106) (dec_true fact276) (dec_false fact278) (dec_false fact279) (dec_true fact115) (dec_true fact114) (dec_false fact280) (dec_true fact99) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, ⟨fact118, fact121⟩, realises150⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared01.fact128, Shared01.fact127, Shared01.fact141, fact291, fact292, Shared01.fact143, Shared01.fact150, Shared01.fact151, Shared01.fact152, Shared01.fact146, fact294, Shared01.fact144, fact295, fact297, Shared01.fact132, Shared01.fact122, Shared01.fact140, Shared01.fact149, Shared01.fact142, Shared01.fact137, fact298, fact299, fact301, fact302, Shared01.fact145, fact303, Shared01.fact129, fact304, fact305, Shared01.fact130, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared01.fact128) (dec_true Shared01.fact127) (dec_true Shared01.fact141) (dec_false fact291) (dec_false fact292) (dec_false Shared01.fact143) (dec_false Shared01.fact150) (dec_false Shared01.fact151) (dec_false Shared01.fact152) (dec_false Shared01.fact146) (dec_false fact294) (dec_false Shared01.fact144) (dec_true fact295) (dec_true fact297) (dec_false Shared01.fact132) (dec_false Shared01.fact122) (dec_true Shared01.fact140) (dec_true Shared01.fact149) (dec_false Shared01.fact142) (dec_false Shared01.fact137) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false Shared01.fact145) (dec_true fact303) (dec_true Shared01.fact129) (dec_true fact304) (dec_true fact305) (dec_true Shared01.fact130) (dec_true fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared01.fact126, Shared01.fact148⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact312, fact313, fact314, fact315, fact320, fact319, fact322, fact324, fact326, fact327, fact328, fact330, fact332, fact333, fact334, fact335, fact336, fact337, fact339, fact341, fact343, fact344, fact346, fact347, fact348, fact351, fact353, fact355, fact357, fact359, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact320) (dec_false fact319) (dec_false fact322) (dec_false fact324) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact344) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_true fact351) (dec_true fact353) (dec_true fact355) (dec_true fact357) (dec_true fact359) (dec_true fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact363, fact365⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact368, fact369, Shared02.fact336, fact370, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, Shared02.fact320, Shared02.fact334, Shared02.fact340, fact384, Shared02.fact332, fact385, fact386, Shared02.fact331, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact368) (dec_false fact369) (dec_false Shared02.fact336) (dec_false fact370) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_true Shared02.fact320) (dec_true Shared02.fact334) (dec_true Shared02.fact340) (dec_false fact384) (dec_true Shared02.fact332) (dec_false fact385) (dec_false fact386) (dec_true Shared02.fact331) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_true fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared02.fact322, Shared02.fact338⟩, realises181⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact220, Shared02.fact10, Shared03.fact494, fact395, fact396, Shared03.fact239, Shared03.fact236, Shared02.fact44, Shared03.fact157, Shared03.fact488, Shared03.fact147, Shared02.fact34, Shared02.fact20, Shared02.fact11, Shared02.fact18, Shared03.fact155, Shared03.fact177, Shared03.fact504, Shared02.fact32, Shared03.fact489, Shared03.fact168, Shared03.fact167, Shared03.fact235, Shared03.fact166, Shared02.fact36, Shared02.fact25, Shared03.fact183, Shared03.fact512, Shared03.fact513, Shared03.fact482, Shared03.fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact220) (dec_false Shared02.fact10) (dec_true Shared03.fact494) (dec_false fact395) (dec_false fact396) (dec_true Shared03.fact239) (dec_true Shared03.fact236) (dec_true Shared02.fact44) (dec_true Shared03.fact157) (dec_true Shared03.fact488) (dec_true Shared03.fact147) (dec_true Shared02.fact34) (dec_true Shared02.fact20) (dec_false Shared02.fact11) (dec_false Shared02.fact18) (dec_true Shared03.fact155) (dec_true Shared03.fact177) (dec_true Shared03.fact504) (dec_false Shared02.fact32) (dec_true Shared03.fact489) (dec_true Shared03.fact168) (dec_true Shared03.fact167) (dec_true Shared03.fact235) (dec_true Shared03.fact166) (dec_false Shared02.fact36) (dec_true Shared02.fact25) (dec_true Shared03.fact183) (dec_true Shared03.fact512) (dec_true Shared03.fact513) (dec_true Shared03.fact482) (dec_true Shared03.fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact148, Shared03.fact188⟩, realises188⟩
-- 1111011111111001111011101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (PreconnectedSpace Empty) ∧ (TopologyByExample.PathPreconnectedSpace Empty) ∧ (LocallyConnectedSpace Empty) ∧ (TopologyByExample.BiconnectedSpace Empty) ∧ (¬(TopologyByExample.HasDispersionPoint Empty)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Empty) ∧ (TotallyDisconnectedSpace Empty) ∧ (TotallySeparatedSpace Empty) ∧ (ZeroDimensionalSpace Empty) ∧ (TopologyByExample.ScatteredSpace Empty) ∧ (DiscreteTopology Empty) ∧ (TopologyByExample.PunctiformSpace Empty) ∧ (TopologyByExample.HasCountableDispersionSet Empty) ∧ (¬(ContractibleSpace Empty)) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (CompactSpace Empty) ∧ (LocallyCompactSpace Empty) ∧ (SigmaCompactSpace Empty) ∧ (TopologyByExample.NowhereLocallyCompactSpace Empty) ∧ (¬(TopologyByExample.HasIsolatedPoint Empty)) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.RigidSpace Empty) ∧ (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.FiniteDimensionalSpace Empty) ∧ (TopologyByExample.CountableDimensionalSpace Empty) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := ⟨fact399, fact401, fact403, fact398, fact404, fact406, fact410, fact415, fact412, fact417, fact416, fact405, fact418, fact419, fact420, fact422, fact423, fact424, fact411, fact426, fact408, fact427, fact428, fact409, fact413, fact429, fact407, fact430, fact431, fact432, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (Empty) = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  Core.mk_realises 2138546159 (dec_true fact399) (dec_true fact401) (dec_true fact403) (dec_true fact398) (dec_false fact404) (dec_true fact406) (dec_true fact410) (dec_true fact415) (dec_true fact412) (dec_true fact417) (dec_true fact416) (dec_true fact405) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_true fact422) (dec_true fact423) (dec_true fact424) (dec_true fact411) (dec_false fact426) (dec_true fact408) (dec_true fact427) (dec_true fact428) (dec_false fact409) (dec_true fact413) (dec_true fact429) (dec_true fact407) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_true fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, ⟨fact437, fact439⟩, realises189⟩
-- 0000000000001000110000000111111: sum(half-open-interval, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact442, fact443, fact444, fact445, fact448, fact447, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  Core.mk_realises 2114129920 (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact448) (dec_false fact447) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact477, fact478⟩, realises224⟩
-- 0000000000001000000000000111111: sum(half-open-interval, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) := ⟨fact479, fact480, fact481, fact482, fact485, fact484, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  Core.mk_realises 2113933312 (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact485) (dec_false fact484) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_true fact506) (dec_true fact507) (dec_true fact508) (dec_true fact509) (dec_true fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact511, fact512⟩, realises225⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
