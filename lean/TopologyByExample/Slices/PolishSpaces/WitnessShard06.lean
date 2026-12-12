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
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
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
private noncomputable abbrev sp0 := (TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp2 := (OnePoint (ℕ)) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp4 := (ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
private noncomputable abbrev sp5 := (ℕ) ⊕ (ℕ → unitInterval)
private theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
private theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3 : PreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact2 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic9 _ _ _ fact1 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact8 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h11 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact10 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h17 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic113 _ _ _ fact10 Shared03.fact422 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic72 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h25 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h26 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact13 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h31 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h32 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact20 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact21 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic25 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h47 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h48 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic43 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic65 _ _ _ fact23 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact26 : ¬(DiscreteTopology (sp0)) :=
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic83 _ _ fact25 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic114 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact30 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact31 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact32 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact33 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic23 _ _ _ _ fact2 fact33 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact35 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h78 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h79 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ fact30 fact33 fact34 Shared03.fact427 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(ContractibleSpace (sp0)) :=
  propLogic65 _ _ _ fact9 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem fact38 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic114 _ _ _ fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(CompactSpace (sp0)) :=
  have _h86 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h87 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic56 _ _ _ Shared03.fact395 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(LocallyCompactSpace (sp0)) :=
  have _h90 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h91 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic116 _ _ _ Shared03.fact418 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(SigmaCompactSpace (sp0)) :=
  have _h94 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h95 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic56 _ _ _ Shared03.fact394 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem fact43 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic29 _ _ _ _ _ fact32 fact30 fact43 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic96 _ _ _ fact44 Shared03.fact420 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic65 _ _ _ fact34 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h107 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic56 _ _ _ Shared03.fact429 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic117 _ _ _ fact47 fact45 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact50 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact51 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact52 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic28 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact53 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ _ fact52 Shared03.fact407 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ fact29 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact55 : BaireSpace (sp0) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic118 _ _ _ _ _ fact3 fact53 fact55 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact59 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h130 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h131 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic114 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h135 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h134 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic20 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact1 fact19 h135
  exact h134
private theorem fact61 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h136 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h137 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ _ _ fact42 fact60 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h140 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h141 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic113 _ _ _ fact13 Shared03.fact423 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h144 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h145 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic116 _ _ _ Shared03.fact412 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h148 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h149 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic116 _ _ _ Shared03.fact411 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h152 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h153 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic116 _ _ _ Shared03.fact409 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h156 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h157 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic116 _ _ _ Shared03.fact408 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic33 _ _ _ fact31 fact67 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ fact68 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : T1Space (sp2) :=
  propLogic61 _ _ _ Shared03.fact105 Shared03.fact321 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact71 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic164 _ _ _ Shared03.fact103 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact72 : ¬(DiscreteTopology (sp2)) :=
  propLogic56 _ _ _ Shared03.fact267 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact73 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact74 : ¬(PreconnectedSpace (sp2)) :=
  propLogic215 _ _ _ _ fact70 fact71 fact73 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact76 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact107 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact302 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact78 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic0 _ _ _ fact70 fact77 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic56 _ _ _ Shared02.fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact80 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact82 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact307 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact303 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact86 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact87 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact88 : CompactSpace (sp2) :=
  propLogic61 _ _ _ Shared03.fact87 Shared02.fact52 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact89 : LocallyCompactSpace (sp2) :=
  propLogic61 _ _ _ Shared03.fact104 Shared02.fact79 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact90 : SigmaCompactSpace (sp2) :=
  propLogic61 _ _ _ Shared03.fact112 Shared03.fact288 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact290 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic165 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact103 Shared03.fact267 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic193 _ _ _ _ _ _ _ Shared03.fact91 Shared03.fact253 Shared03.fact101 Shared03.fact98 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact95 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact96 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic116 _ _ _ Shared03.fact305 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact97 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ Shared03.fact87 Shared02.fact52 Shared02.fact77 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact98 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic56 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact99 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact263 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact100 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact262 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact101 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact258 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact102 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic61 _ _ _ Shared03.fact94 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact104 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic61 _ _ _ Shared03.fact111 Shared03.fact315 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty (ℕ → unitInterval) := by
  have h236 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty (ℕ → Bool) := by
  have h239 : Nonempty (ℕ → Bool) := inferInstance
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty ℕ := by
  have h242 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h242
  have h241 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h242
    exact (inferInstance))
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h240 : Nonempty (ℕ → Bool) := condition106
  let : Nonempty (ℕ → Bool) := h240
  have h243 : Nonempty ℕ := condition107
  let : Nonempty ℕ := h243
  have h238 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h238
private theorem fact109 : ¬(PreconnectedSpace (sp1)) :=
  have _h237 : Nonempty (ℕ → unitInterval) := condition105
  have _h244 : Nonempty ((ℕ → Bool) × (ℕ)) := condition108
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact110 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h247 : Nonempty (ℕ → unitInterval) := condition105
  have _h248 : Nonempty ((ℕ → Bool) × (ℕ)) := condition108
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact111 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic159 _ _ _ Shared03.fact218 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact112 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact113 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic158 _ _ _ Shared02.fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact302 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact116 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact328 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact117 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact332 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact338 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact307 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact120 : ¬(DiscreteTopology (sp1)) :=
  propLogic158 _ _ _ Shared03.fact267 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact121 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact303 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact122 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact124 : ¬(CompactSpace (sp1)) :=
  propLogic159 _ _ _ Shared03.fact203 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact125 : LocallyCompactSpace (sp1) :=
  propLogic157 _ _ _ Shared02.fact79 Shared03.fact217 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact126 : SigmaCompactSpace (sp1) :=
  propLogic157 _ _ _ Shared03.fact288 Shared03.fact227 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact127 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact290 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact128 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic188 _ _ _ Shared03.fact274 Shared03.fact216 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h287 : Nonempty (ℕ → unitInterval) := condition105
  have _h288 : Nonempty ((ℕ → Bool) × (ℕ)) := condition108
  propLogic216 _ _ _ Shared03.fact280 Shared03.fact218 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic14 _ _ _ Shared02.fact60 Shared03.fact209 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic190 _ _ _ Shared03.fact305 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact134 : SecondCountableTopology (sp1) :=
  propLogic157 _ _ _ Shared03.fact253 Shared03.fact225 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic158 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h303 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h298 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic40 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact134 fact135 h303
  exact h298
private theorem fact137 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact263 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact138 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact262 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact139 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact258 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact140 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic158 _ _ _ Shared03.fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic157 _ _ _ Shared03.fact236 Shared03.fact204 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact142 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic157 _ _ _ Shared03.fact315 Shared03.fact226 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact143 : ¬(PreconnectedSpace (sp3)) :=
  have _h317 : Nonempty (ℕ → Bool) := condition106
  have _h318 : Nonempty (ℕ → unitInterval) := condition105
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact144 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h321 : Nonempty (ℕ → Bool) := condition106
  have _h322 : Nonempty (ℕ → unitInterval) := condition105
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact145 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact178 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact146 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact147 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic56 _ _ _ Shared02.fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact148 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact302 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact150 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact151 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact182 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact154 : ¬(DiscreteTopology (sp3)) :=
  propLogic65 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact303 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact156 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact158 : CompactSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact118 Shared02.fact52 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact159 : LocallyCompactSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact175 Shared02.fact79 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact160 : SigmaCompactSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact187 Shared03.fact288 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact220 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic96 _ _ _ Shared03.fact165 Shared03.fact274 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h361 : Nonempty (ℕ → Bool) := condition106
  have _h362 : Nonempty (ℕ → unitInterval) := condition105
  propLogic123 _ _ _ Shared03.fact178 Shared03.fact280 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ _ Shared03.fact208 Shared02.fact60 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact167 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ Shared03.fact222 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact168 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ Shared03.fact118 Shared02.fact52 Shared02.fact77 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic56 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact170 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact263 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact171 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact262 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact172 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact258 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact173 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact121 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact175 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic61 _ _ _ Shared03.fact135 Shared03.fact315 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact176 : ¬(PreconnectedSpace (sp5)) :=
  have _h389 : Nonempty ℕ := condition107
  have _h390 : Nonempty (ℕ → unitInterval) := condition105
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact177 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h393 : Nonempty ℕ := condition107
  have _h394 : Nonempty (ℕ → unitInterval) := condition105
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact178 : LocallyConnectedSpace (sp5) :=
  propLogic61 _ _ _ Shared03.fact25 Shared03.fact280 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact180 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic56 _ _ _ Shared02.fact74 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact302 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact183 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact328 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact184 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact332 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact338 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact186 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact307 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact187 : ¬(DiscreteTopology (sp5)) :=
  propLogic56 _ _ _ Shared03.fact267 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact188 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact303 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact189 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact190 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact191 : ¬(CompactSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact5 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact192 : LocallyCompactSpace (sp5) :=
  propLogic61 _ _ _ Shared03.fact26 Shared02.fact79 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact193 : SigmaCompactSpace (sp5) :=
  propLogic61 _ _ _ Shared03.fact38 Shared03.fact288 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact194 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic65 _ _ _ Shared03.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact195 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic164 _ _ _ Shared03.fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h433 : Nonempty ℕ := condition107
  have _h434 : Nonempty (ℕ → unitInterval) := condition105
  propLogic192 _ _ _ _ _ Shared03.fact32 Shared03.fact328 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ _ Shared03.fact14 Shared02.fact60 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact200 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic114 _ _ _ Shared03.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact201 : SecondCountableTopology (sp5) :=
  propLogic61 _ _ _ Shared03.fact36 Shared03.fact253 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact202 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic56 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h449 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h444 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic40 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact201 fact202 h449
  exact h444
private theorem fact204 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact263 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact205 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact262 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact206 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact258 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact207 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact208 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic61 _ _ _ Shared03.fact6 Shared03.fact236 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact209 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic61 _ _ _ Shared03.fact37 Shared03.fact315 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact210 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic0 _ _ _ Shared03.fact321 Shared03.fact302 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact211 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic5 _ _ Shared02.fact74 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact212 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact213 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic30 _ _ _ fact213 Shared02.fact101 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact215 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic41 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact217 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem fact218 : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact219 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact220 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic9 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact223 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic72 _ _ _ fact2 fact221 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact224 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic90 _ _ _ fact52 fact223 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact225 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact226 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact227 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic86 _ _ _ _ _ fact43 fact218 fact33 fact217 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact228 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact229 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic22 _ _ _ _ fact228 fact52 fact218 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact230 : PerfectlyNormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact231 : CompletelyNormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact232 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic19 _ _ _ _ fact52 fact231 fact229 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact233 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact234 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact235 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact236 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact237 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact238 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact239 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact240 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic20 _ _ _ fact235 fact239 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact241 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact240 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic12 _ _ _ fact236 fact239 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact243 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic25 _ _ _ fact234 fact239 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact244 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact245 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact246 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact247 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact248 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic45 _ _ _ _ _ fact245 fact247 fact246 fact238 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic31 _ _ _ fact235 fact239 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact250 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact251 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact252 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact253 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact254 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact255 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact256 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic9 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact257 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact258 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact259 : BaireSpace TopologyByExample.HawaiianEarring :=
  propLogic9 _ _ _ fact258 fact254 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition260 : Nonempty TopologyByExample.HawaiianEarring := by
  have h540 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h540
private theorem fact261 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h541 : Nonempty TopologyByExample.HawaiianEarring := condition260
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  propLogic29 _ _ _ _ _ fact247 fact259 fact257 fact261 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact263 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact264 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic23 _ _ _ _ fact234 fact263 fact261 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact265 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact267 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact268 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic28 _ _ _ fact258 fact267 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact269 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogic72 _ _ _ fact234 fact265 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic90 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact271 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact273 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact274 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic86 _ _ _ _ _ fact257 fact254 fact263 fact251 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact276 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic22 _ _ _ _ fact275 fact268 fact254 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact277 : PerfectlyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact278 : CompletelyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic19 _ _ _ _ fact268 fact278 fact276 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic9 _ _ _ fact246 fact255 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact281 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact282 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic41 _ _ _ Shared01.fact118 Shared01.fact135 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact283 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact282 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact284 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact285 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic30 _ _ _ fact284 Shared01.fact135 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact286 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ Shared01.fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h585 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h585
private theorem fact288 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h586 : Nonempty (Set.Ico (0 : ℝ) 1) := condition287
  propLogic28 _ _ _ Shared01.fact127 Shared01.fact128 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact290 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic118 _ _ _ _ _ Shared01.fact127 Shared01.fact146 Shared01.fact123 fact289 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact292 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact293 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared01.fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact295 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h600 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h599 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic2 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact293 h600
    exact h599
private theorem fact297 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ _ Shared01.fact146 fact296 Shared01.fact129 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty (ℕ → ℕ) := by
  have h603 : Nonempty (ℕ → ℕ) := inferInstance
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty ℝ := by
  have h607 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty (ℝ ⊕ ℝ) := by
  have h608 : Nonempty ℝ := condition299
  let : Nonempty ℝ := h608
  have h606 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h609 : Nonempty (ℝ ⊕ ℝ) := condition300
  let : Nonempty (ℝ ⊕ ℝ) := h609
  have h605 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h605
private theorem fact302 : ¬(PreconnectedSpace (sp4)) :=
  have _h604 : Nonempty (ℕ → ℕ) := condition298
  have _h610 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition301
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact303 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h613 : Nonempty (ℕ → ℕ) := condition298
  have _h614 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition301
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact304 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact393 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact305 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact306 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact377 Shared03.fact377 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact307 : T1Space (sp4) :=
  propLogic47 _ _ _ Shared00.fact34 fact306 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact381 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact309 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic46 _ _ _ fact308 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact310 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact307 fact309 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact311 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact379 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact312 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic46 _ _ _ fact311 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact313 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact383 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact314 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic46 _ _ _ fact313 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact315 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact391 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic46 _ _ _ fact315 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact396 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact318 : ¬(DiscreteTopology (sp4)) :=
  propLogic50 _ _ _ Shared01.fact378 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact319 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact370 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact320 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic46 _ _ _ fact319 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact321 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact352 Shared03.fact352 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact322 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic47 _ _ _ Shared00.fact44 fact321 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact323 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact324 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact325 : ¬(CompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact360 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact326 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact390 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact327 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact400 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact328 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic218 _ _ Shared03.fact368 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact329 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic46 _ _ _ fact328 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact330 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic219 _ _ Shared03.fact363 Shared03.fact363 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic84 _ _ _ Shared00.fact45 fact330 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact332 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact366 Shared03.fact366 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h675 : Nonempty (ℕ → ℕ) := condition298
  have _h676 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition301
  propLogic135 _ _ _ Shared01.fact393 fact332 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact335 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic220 _ _ Shared03.fact342 Shared03.fact342 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact336 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact372 fact335 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact337 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic85 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact341 Shared03.fact341 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact340 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact363 fact339 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact341 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact348 Shared03.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact342 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic47 _ _ _ Shared00.fact35 fact341 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h697 : (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) → (TopologyByExample.EmbeddableInRealLine (sp4)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (¬(LocallyCompactSpace (sp4))) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp4
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) := h1
      let : TopologyByExample.EmbeddableInRealLine (sp4) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h688 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic221 (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (LocallyCompactSpace (sp4)) fact340 fact342 fact336 fact326 h697
    exact h688
private theorem fact344 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact347 Shared03.fact347 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact345 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact385 fact344 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact346 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact350 Shared03.fact350 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact347 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact386 fact346 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact348 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact345 Shared03.fact345 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact349 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact374 fact348 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact350 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact387 Shared03.fact387 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact351 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact409 fact350 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact352 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic217 _ _ Shared03.fact373 Shared03.fact373 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact353 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact367 fact352 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty Bool := by
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  exact h720
private theorem fact355 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h719 : Nonempty (ℕ → Bool) := condition106
  have _h722 : Nonempty Bool := condition354
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact356 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h725 : Nonempty (ℕ → Bool) := condition106
  have _h726 : Nonempty Bool := condition354
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact357 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact358 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact359 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared03.fact229 Shared03.fact83 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact360 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared03.fact134 Shared03.fact73 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact361 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared01.fact66 Shared03.fact84 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact362 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared03.fact155 Shared03.fact86 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact363 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact182 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact364 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact365 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared01.fact54 Shared03.fact74 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact366 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared02.fact324 Shared03.fact64 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact367 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact368 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact369 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic50 _ _ _ Shared03.fact220 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact370 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h755 : Nonempty (ℕ → Bool) := condition106
  have _h756 : Nonempty Bool := condition354
  propLogic135 _ _ _ Shared03.fact178 Shared03.fact70 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact371 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact372 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact373 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic85 _ _ _ Shared03.fact222 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h765 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h764 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic199 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact118 Shared03.fact48 Shared03.fact205 Shared03.fact51 h765
    exact h764
private theorem fact375 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared03.fact145 Shared03.fact59 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact376 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared02.fact316 Shared03.fact61 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact377 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared02.fact321 Shared03.fact62 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact378 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared03.fact146 Shared03.fact60 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact379 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic47 _ _ _ Shared02.fact369 Shared03.fact85 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic6 _ _ Shared03.fact54 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact381 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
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
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact54, fact69⟩, realises2⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact74, fact75, fact76, fact78, fact80, fact77, fact81, fact82, fact83, fact84, fact72, fact85, fact79, fact86, fact87, fact88, fact89, fact90, fact91, fact71, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact77) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact72) (dec_false fact85) (dec_false fact79) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_true fact71) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact103, fact104⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact109, fact110, fact111, fact112, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact113, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact136, fact135, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact113) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact141, fact142⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact143, fact144, fact145, fact146, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact147, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact147) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact174, fact175⟩, realises38⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact176, fact177, fact178, fact179, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact180, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact203, fact202, fact204, fact205, fact206, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact180) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact203) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact208, fact209⟩, realises43⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared03.fact247, Shared03.fact295, Shared03.fact280, fact210, fact211, Shared03.fact302, Shared03.fact328, Shared03.fact332, Shared03.fact338, Shared03.fact307, Shared03.fact267, Shared03.fact303, Shared02.fact74, Shared03.fact289, fact212, Shared02.fact52, Shared02.fact79, Shared03.fact288, Shared03.fact290, Shared03.fact274, Shared03.fact273, Shared03.fact272, Shared02.fact60, fact214, Shared03.fact305, Shared02.fact77, Shared02.fact73, Shared03.fact263, Shared03.fact262, Shared03.fact258, Shared03.fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared03.fact247) (dec_true Shared03.fact295) (dec_true Shared03.fact280) (dec_false fact210) (dec_false fact211) (dec_false Shared03.fact302) (dec_false Shared03.fact328) (dec_false Shared03.fact332) (dec_false Shared03.fact338) (dec_false Shared03.fact307) (dec_false Shared03.fact267) (dec_false Shared03.fact303) (dec_false Shared02.fact74) (dec_true Shared03.fact289) (dec_true fact212) (dec_true Shared02.fact52) (dec_true Shared02.fact79) (dec_true Shared03.fact288) (dec_false Shared03.fact290) (dec_false Shared03.fact274) (dec_true Shared03.fact273) (dec_true Shared03.fact272) (dec_true Shared02.fact60) (dec_false fact214) (dec_false Shared03.fact305) (dec_false Shared02.fact77) (dec_false Shared02.fact73) (dec_false Shared03.fact263) (dec_false Shared03.fact262) (dec_false Shared03.fact258) (dec_false Shared03.fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared03.fact236, Shared03.fact315⟩, realises46⟩
-- 1100000000001001110000000001111: extended-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (CompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) := ⟨fact2, fact1, fact5, fact215, fact216, fact13, fact15, fact17, fact21, fact23, fact25, fact27, fact217, fact9, fact37, fact42, fact220, fact43, fact44, fact34, fact221, fact222, fact224, fact225, fact58, fact60, fact226, fact227, fact228, fact229, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (TopologyByExample.ExtendedTopologistsSineCurve) = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  Core.mk_realises 2013499395 (dec_true fact2) (dec_true fact1) (dec_false fact5) (dec_false fact215) (dec_false fact216) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_true fact217) (dec_false fact9) (dec_false fact37) (dec_true fact42) (dec_true fact220) (dec_true fact43) (dec_false fact44) (dec_false fact34) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact58) (dec_false fact60) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ExtendedTopologistsSineCurve), inferInstance, ⟨fact29, fact68⟩, realises118⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact234, fact233, fact237, fact240, fact241, fact242, fact243, fact244, fact248, fact249, fact239, fact250, fact251, fact252, fact253, fact245, fact256, fact257, fact262, fact264, fact265, fact266, fact270, fact271, fact272, fact238, fact273, fact274, fact275, fact276, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact234) (dec_true fact233) (dec_true fact237) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact248) (dec_false fact249) (dec_false fact239) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_true fact245) (dec_true fact256) (dec_true fact257) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact238) (dec_false fact273) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact280, fact281⟩, realises120⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared01.fact127, Shared01.fact126, Shared01.fact139, fact282, fact283, Shared01.fact142, Shared01.fact148, Shared01.fact149, Shared01.fact150, Shared01.fact145, fact285, Shared01.fact143, fact286, fact288, Shared01.fact131, Shared01.fact124, Shared01.fact138, Shared01.fact140, Shared01.fact141, Shared01.fact136, fact289, fact290, fact291, fact292, Shared01.fact144, fact293, Shared01.fact128, fact294, fact295, Shared01.fact129, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared01.fact127) (dec_true Shared01.fact126) (dec_true Shared01.fact139) (dec_false fact282) (dec_false fact283) (dec_false Shared01.fact142) (dec_false Shared01.fact148) (dec_false Shared01.fact149) (dec_false Shared01.fact150) (dec_false Shared01.fact145) (dec_false fact285) (dec_false Shared01.fact143) (dec_true fact286) (dec_true fact288) (dec_false Shared01.fact131) (dec_false Shared01.fact124) (dec_true Shared01.fact138) (dec_true Shared01.fact140) (dec_false Shared01.fact141) (dec_false Shared01.fact136) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false Shared01.fact144) (dec_true fact293) (dec_true Shared01.fact128) (dec_true fact294) (dec_true fact295) (dec_true Shared01.fact129) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared01.fact125, Shared01.fact147⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact302, fact303, fact304, fact305, fact310, fact309, fact312, fact314, fact316, fact317, fact318, fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact329, fact331, fact333, fact334, fact336, fact337, fact338, fact343, fact342, fact345, fact347, fact349, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact310) (dec_false fact309) (dec_false fact312) (dec_false fact314) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact320) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_true fact343) (dec_true fact342) (dec_true fact345) (dec_true fact347) (dec_true fact349) (dec_true fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact340, fact353⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact355, fact356, Shared03.fact478, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, Shared03.fact473, Shared03.fact477, Shared03.fact480, fact369, Shared03.fact476, fact370, fact371, Shared03.fact475, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact355) (dec_false fact356) (dec_false Shared03.fact478) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_true Shared03.fact473) (dec_true Shared03.fact477) (dec_true Shared03.fact480) (dec_false fact369) (dec_true Shared03.fact476) (dec_false fact370) (dec_false fact371) (dec_true Shared03.fact475) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared03.fact474, Shared03.fact479⟩, realises181⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact54, Shared03.fact55, Shared03.fact70, fact380, fact381, Shared03.fact83, Shared03.fact73, Shared03.fact84, Shared03.fact86, Shared03.fact65, Shared03.fact49, Shared03.fact74, Shared03.fact64, Shared03.fact56, Shared03.fact63, Shared03.fact48, Shared03.fact69, Shared03.fact79, Shared03.fact72, Shared03.fact66, Shared03.fact68, Shared03.fact47, Shared03.fact58, Shared03.fact44, Shared03.fact76, Shared03.fact51, Shared03.fact59, Shared03.fact61, Shared03.fact62, Shared03.fact60, Shared03.fact85⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact54) (dec_false Shared03.fact55) (dec_true Shared03.fact70) (dec_false fact380) (dec_false fact381) (dec_true Shared03.fact83) (dec_true Shared03.fact73) (dec_true Shared03.fact84) (dec_true Shared03.fact86) (dec_true Shared03.fact65) (dec_true Shared03.fact49) (dec_true Shared03.fact74) (dec_true Shared03.fact64) (dec_false Shared03.fact56) (dec_false Shared03.fact63) (dec_true Shared03.fact48) (dec_true Shared03.fact69) (dec_true Shared03.fact79) (dec_false Shared03.fact72) (dec_true Shared03.fact66) (dec_true Shared03.fact68) (dec_true Shared03.fact47) (dec_true Shared03.fact58) (dec_true Shared03.fact44) (dec_false Shared03.fact76) (dec_true Shared03.fact51) (dec_true Shared03.fact59) (dec_true Shared03.fact61) (dec_true Shared03.fact62) (dec_true Shared03.fact60) (dec_true Shared03.fact85)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact50, Shared03.fact78⟩, realises188⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
