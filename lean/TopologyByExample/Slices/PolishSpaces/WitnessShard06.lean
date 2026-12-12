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
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IndecomposableExamples
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RationalTangentDisc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp4 := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private noncomputable abbrev sp5 := (Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp6 := (ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
private theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
private theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3 : PreconnectedSpace (sp1) :=
  propLogic12 _ _ _ fact2 Shared02.fact267 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic12 _ _ _ fact1 Shared02.fact266 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic53 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact10 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h17 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic117 _ _ _ fact10 Shared02.fact288 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic16 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h25 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h26 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic53 _ _ _ fact13 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h31 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h32 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic53 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic53 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact20 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact21 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic18 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h47 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h48 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic53 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic8 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic53 _ _ _ fact23 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact26 : ¬(DiscreteTopology (sp1)) :=
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic34 _ _ fact25 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic118 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h68 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h69 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact281 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(ContractibleSpace (sp1)) :=
  propLogic53 _ _ _ fact9 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem fact32 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic118 _ _ _ fact31 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(CompactSpace (sp1)) :=
  have _h76 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h77 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic47 _ _ _ Shared02.fact260 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(LocallyCompactSpace (sp1)) :=
  have _h80 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h81 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact284 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(SigmaCompactSpace (sp1)) :=
  have _h84 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h85 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic47 _ _ _ Shared02.fact259 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem fact37 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact38 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h91 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic9 _ _ fact37 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact39 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic66 _ _ _ fact38 Shared02.fact286 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact42 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact43 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact2 fact43 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic53 _ _ _ fact44 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h106 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h107 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic47 _ _ _ Shared02.fact296 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic120 _ _ _ fact46 fact39 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact49 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact50 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact51 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic10 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact52 : SecondCountableTopology (sp1) :=
  propLogic12 _ _ _ fact51 Shared02.fact272 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic12 _ _ _ fact40 Shared02.fact261 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : BaireSpace (sp1) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic121 _ _ _ _ _ fact3 fact52 fact54 fact47 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h129 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h130 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic118 _ _ _ fact57 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h134 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h133 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic94 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact1 fact19 h134
  exact h133
private theorem fact60 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h135 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h136 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic122 _ _ _ _ _ fact36 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h139 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h140 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic117 _ _ _ fact13 Shared02.fact289 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h143 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h144 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact279 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h147 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h148 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact278 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h151 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h152 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact274 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h155 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h156 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared02.fact273 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact67 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic11 _ _ _ fact41 fact67 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic12 _ _ _ fact68 Shared02.fact269 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact71 : PreconnectedSpace (sp3) :=
  propLogic28 _ _ fact70 («conditional_rule.countable-power-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  propLogic42 _ _ fact72 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact74 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact75 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic221 _ _ _ fact74 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact76 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact77 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact78 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact79 : T1Space (sp3) :=
  propLogic28 _ _ fact78 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic42 _ _ fact80 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic0 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact83 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact84 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic109 _ _ _ fact83 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact85 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic42 _ _ fact83 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact87 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact88 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic42 _ _ fact87 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact89 : ¬(IndiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact90 : ¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic18 _ _ _ fact70 fact89 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic42 _ _ fact90 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact92 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact93 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic33 _ _ fact93 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact95 : ¬(DiscreteTopology (sp3)) :=
  propLogic33 _ _ fact93 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic40 _ _ fact96 («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact98 : ¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact99 : ¬(ContractibleSpace (sp3)) :=
  propLogic40 _ _ fact98 («conditional_rule.countable-power-contractible-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact100 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ _ fact100 fact93 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact102 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic107 _ _ _ _ fact101 («conditional_rule.countable-power-polish-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact103 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact104 : CompactSpace (sp3) :=
  propLogic28 _ _ fact103 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact105 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact106 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact107 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic12 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact108 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ _ fact107 fact103 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact109 : SigmaCompactSpace (sp3) :=
  propLogic38 _ _ fact103 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact110 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic38 _ _ fact103 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact111 : ¬(Subsingleton (sp3)) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp3)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic96 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-nowhere-locally-compact-implies-subsingleton» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h237 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h237
private theorem fact114 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  have _h238 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition113
  propLogic110 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact115 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact116 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact117 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact118 : TopologyByExample.BihomogeneousSpace (sp3) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic12 _ _ _ fact76 fact106 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic28 _ _ fact119 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact121 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact122 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact123 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic28 _ _ fact122 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic97 _ _ _ _ _ _ fact120 fact123 fact71 fact108 fact75 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (sp3)))
private theorem fact125 : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) :=
  propLogic125 _ _ fact100 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h261 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition113
  propLogic111 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h264 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (PreconnectedSpace (sp3)) → (LocallyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : PreconnectedSpace (sp3) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp3))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp3))
  have h263 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic89 (PreconnectedSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (LocallyConnectedSpace (sp3)) fact71 fact75 h264
  exact h263
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic224 _ _ _ fact83 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact129 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact130 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp3)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic30 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic227 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.DisjointCubes := by
  have h276 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h278 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h278
private theorem fact135 : ¬(PreconnectedSpace (sp2)) :=
  have _h277 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h279 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h282 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h283 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : LocallyConnectedSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact262 Shared00.fact245 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact139 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic53 _ _ _ Shared03.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact140 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact141 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(DiscreteTopology (sp2)) :=
  propLogic53 _ _ _ Shared03.fact255 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact267 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact148 : ¬(ContractibleSpace (sp2)) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact150 : ¬(CompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact151 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic47 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : SigmaCompactSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact274 Shared00.fact274 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact153 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic66 _ _ _ Shared03.fact258 Shared00.fact304 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h322 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h323 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic135 _ _ _ _ _ Shared03.fact261 Shared00.fact238 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact157 : SecondCountableTopology (sp2) :=
  propLogic50 _ _ _ Shared03.fact259 Shared00.fact268 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : T2Space (sp2) :=
  propLogic50 _ _ _ Shared03.fact269 Shared00.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact159 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact152 fact157 fact158 fact151 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact161 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic118 _ _ _ Shared03.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic53 _ _ _ Shared03.fact256 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h340 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h337 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact157 fact162 h340
  exact h337
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact254 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact253 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact252 Shared00.fact296 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact277 Shared00.fact314 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact247 Shared00.fact206 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic50 _ _ _ Shared03.fact273 Shared00.fact267 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (sp4) := by
  have h355 : Nonempty TopologyByExample.DisjointCubes := condition133
  let : Nonempty TopologyByExample.DisjointCubes := h355
  have h354 : Nonempty (sp4) := inferInstance
  exact h354
private theorem fact171 : ¬(PreconnectedSpace (sp0)) :=
  have _h356 : Nonempty (sp4) := condition170
  have _h357 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h360 : Nonempty (sp4) := condition170
  have _h361 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : LocallyConnectedSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact346 Shared00.fact245 («conditional_rule.sum-locally-connected» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact175 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ Shared00.fact301 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact177 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact308 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact312 («conditional_rule.sum-totally-disconnected» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact313 («conditional_rule.sum-totally-separated» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact315 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact311 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ Shared00.fact298 («conditional_rule.sum-discrete» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact309 («conditional_rule.sum-punctiform» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(ContractibleSpace (sp0)) :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact186 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact197 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : SigmaCompactSpace (sp4) :=
  propLogic44 _ _ _ Shared03.fact274 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact189 : SigmaCompactSpace (sp0) :=
  propLogic50 _ _ _ fact188 Shared00.fact274 («conditional_rule.sum-sigma-compact» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact249 («conditional_rule.sum-nowhere-locally-compact» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic170 _ _ _ Shared00.fact338 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h402 : Nonempty (sp4) := condition170
  have _h403 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic135 _ _ _ _ _ Shared00.fact343 Shared00.fact238 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact194 : SecondCountableTopology (sp0) :=
  propLogic50 _ _ _ Shared00.fact351 Shared00.fact268 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : T2Space (sp4) :=
  propLogic44 _ _ _ Shared03.fact269 Shared03.fact158 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact196 : T2Space (sp0) :=
  propLogic50 _ _ _ fact195 Shared00.fact278 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic86 _ _ _ _ _ fact189 fact194 fact196 fact187 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ Shared00.fact310 («conditional_rule.sum-not-rigid-clauses» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ Shared00.fact299 («conditional_rule.sum-embeddable-in-real-line» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h422 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h419 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact194 fact200 h422
  exact h419
private theorem fact202 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ Shared00.fact297 («conditional_rule.sum-dim-at-most-one» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic53 _ _ _ Shared00.fact334 («conditional_rule.sum-finite-dimensional» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact330 Shared00.fact296 («conditional_rule.sum-countable-dimensional» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact362 Shared00.fact314 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact319 Shared00.fact206 («conditional_rule.sum-completely-metrizable» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic50 _ _ _ Shared00.fact352 Shared00.fact267 («conditional_rule.sum-separable» (X := (sp4)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty Bool := by
  have h438 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h438
  have h437 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h438
    exact (inferInstance))
  exact h437
private theorem fact209 : ¬(PreconnectedSpace (sp4)) :=
  have _h436 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h439 : Nonempty Bool := condition208
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h442 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h443 : Nonempty Bool := condition208
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact212 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic36 _ _ _ Shared03.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact215 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact216 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact219 : ¬(DiscreteTopology (sp4)) :=
  propLogic36 _ _ _ Shared03.fact255 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact267 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact221 : ¬(ContractibleSpace (sp4)) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact222 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact223 : ¬(CompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared03.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h472 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h473 : Nonempty Bool := condition208
  propLogic171 _ _ _ _ _ Shared03.fact271 Shared03.fact140 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic36 _ _ _ Shared03.fact256 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h484 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h481 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) Shared00.fact351 fact228 h484
  exact h481
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic89 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact231 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h489 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic18 _ _ _ fact36 fact9 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic228 _ _ _ _ fact1 fact19 fact231 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (h3 := h3))
private theorem fact233 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem fact234 : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact235 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic12 _ _ _ fact234 fact37 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic97 _ _ _ _ _ _ fact40 fact68 fact2 fact235 fact5 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact239 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact240 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact241 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic77 _ _ _ _ _ fact66 fact234 fact43 fact233 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact242 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact243 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic68 _ _ _ _ fact242 fact51 fact234 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact244 : NormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic10 _ _ _ fact36 fact42 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic11 _ _ _ fact244 fact242 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact247 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact248 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic25 _ _ _ fact121 fact248 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact250 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact251 : SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h523 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h523
private theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) :=
  have _h524 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic9 _ _ fact106 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic25 _ _ _ fact116 fact250 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic97 _ _ _ _ _ _ fact119 fact122 fact70 fact107 fact74 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact256 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact257 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact258 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := by
  have h535 : (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) → (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DyadicSolenoid.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
  have h534 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := propLogic89 (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) fact70 fact74 h535
  exact h534
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
private theorem fact261 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic68 _ _ _ _ fact262 fact121 fact105 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact264 : NormalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic10 _ _ _ fact103 fact77 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic11 _ _ _ fact264 fact262 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact266 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic89 _ _ _ Shared00.fact82 Shared00.fact99 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h549 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h549
private theorem fact269 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h550 : Nonempty (Set.Ico (0 : ℝ) 1) := condition268
  propLogic10 _ _ _ Shared00.fact91 Shared00.fact92 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ Shared00.fact106 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic179 _ _ _ _ _ _ Shared00.fact87 Shared00.fact117 Shared00.fact91 Shared00.fact109 fact270 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact272 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition273 : Nonempty (ℕ → ℕ) := by
  have h559 : Nonempty (ℕ → ℕ) := inferInstance
  exact h559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nonempty ℝ := by
  have h563 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty (ℝ ⊕ ℝ) := by
  have h564 : Nonempty ℝ := condition274
  let : Nonempty ℝ := h564
  have h562 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h565 : Nonempty (ℝ ⊕ ℝ) := condition275
  let : Nonempty (ℝ ⊕ ℝ) := h565
  have h561 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h561
private theorem fact277 : ¬(PreconnectedSpace (sp6)) :=
  have _h560 : Nonempty (ℕ → ℕ) := condition273
  have _h566 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition276
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h569 : Nonempty (ℕ → ℕ) := condition273
  have _h570 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition276
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact279 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact83 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact280 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact281 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact442 Shared01.fact442 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact282 : T1Space (sp6) :=
  propLogic44 _ _ _ Shared03.fact68 fact281 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact446 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact284 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic27 _ _ _ fact283 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact285 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact282 fact284 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact286 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact444 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact287 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic27 _ _ _ fact286 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact288 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact448 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact289 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic27 _ _ _ fact288 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact290 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact454 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ fact290 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact292 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact293 : ¬(DiscreteTopology (sp6)) :=
  propLogic36 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact294 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact435 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact295 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic27 _ _ _ fact294 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact296 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact415 Shared01.fact415 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact297 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic44 _ _ _ Shared03.fact78 fact296 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact298 : ¬(ContractibleSpace (sp6)) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact299 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact300 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact301 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact302 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact92 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact303 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact433 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact304 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic27 _ _ _ fact303 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact305 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic231 _ _ Shared01.fact426 Shared01.fact426 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact306 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic39 _ _ _ Shared03.fact80 fact305 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact307 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact431 Shared01.fact431 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h631 : Nonempty (ℕ → ℕ) := condition273
  have _h632 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition276
  propLogic137 _ _ _ Shared03.fact83 fact307 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact310 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic232 _ _ Shared01.fact405 Shared01.fact405 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact311 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic29 _ _ _ Shared03.fact56 fact310 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact312 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact313 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact87 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h646 : (((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ ⊕ ℝ
      let Y : Type _ := ℝ ⊕ ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)))
    have h645 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic233 (CompactSpace (ℝ ⊕ ℝ)) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) Shared01.fact428 Shared01.fact428 Shared01.fact402 Shared01.fact402 h646
    exact h645
private theorem fact315 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic230 _ _ Shared01.fact402 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h649 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))
    have h644 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic234 (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared03.fact81 fact314 Shared03.fact41 fact315 h649
    exact h644
private theorem fact317 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact411 Shared01.fact411 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact318 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic44 _ _ _ Shared03.fact69 fact317 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact319 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact410 Shared01.fact410 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact320 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact64 fact319 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact321 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact413 Shared01.fact413 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact322 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact70 fact321 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact323 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact408 Shared01.fact408 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact324 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact59 fact323 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact325 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact451 Shared01.fact451 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact326 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact97 fact325 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact404 Shared01.fact404 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact328 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact44 fact327 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact329 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic229 _ _ Shared01.fact438 Shared01.fact438 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact330 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact91 fact329 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition331 : Nonempty (ℕ → Bool) := by
  have h679 : Nonempty (ℕ → Bool) := inferInstance
  exact h679
private theorem fact332 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h680 : Nonempty (ℕ → Bool) := condition331
  have _h681 : Nonempty Bool := condition208
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h684 : Nonempty (ℕ → Bool) := condition331
  have _h685 : Nonempty Bool := condition208
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact335 : T1Space ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact160 Shared03.fact159 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact336 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic136 _ _ _ Shared03.fact129 Shared03.fact128 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic96 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact338 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact164 Shared03.fact163 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact339 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact162 Shared03.fact140 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact340 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact167 Shared03.fact166 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact341 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact147 Shared03.fact146 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact151 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact343 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact344 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact142 Shared03.fact141 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact345 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact123 Shared02.fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact346 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact347 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact348 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact349 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h718 : Nonempty (ℕ → Bool) := condition331
  have _h719 : Nonempty Bool := condition208
  propLogic137 _ _ _ Shared03.fact133 Shared02.fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact350 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact351 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact352 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic31 _ _ _ Shared03.fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h728 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h727 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic158 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact104 Shared03.fact103 Shared03.fact105 Shared02.fact25 h728
    exact h727
private theorem fact354 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact115 Shared03.fact138 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact355 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact117 Shared02.fact16 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact356 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact119 Shared02.fact17 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact357 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact116 Shared02.fact15 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact358 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared03.fact168 Shared02.fact45 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic4 _ _ Shared03.fact108 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact360 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
private theorem fact361 : Subsingleton Empty := inferInstance
private theorem fact362 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact363 : PreconnectedSpace Empty :=
  propLogic1 _ _ fact362 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact364 : TopologyByExample.ArcConnectedSpace Empty :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (Empty)))
private theorem fact365 : TopologyByExample.PathPreconnectedSpace Empty :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Empty)))
private theorem fact366 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact367 : LocallyConnectedSpace Empty :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Empty)))
private theorem fact368 : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
private theorem fact369 : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
private theorem fact370 : TopologyByExample.TotallyPathDisconnectedSpace Empty :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Empty)))
private theorem fact371 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact372 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact373 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact374 : TotallyDisconnectedSpace Empty :=
  propLogic235 _ _ _ _ fact371 fact372 fact373 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem fact375 : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
private theorem fact376 : ZeroDimensionalSpace Empty :=
  propLogic24 _ _ _ fact371 fact375 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (Empty)))
private theorem fact377 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact378 : T0Space Empty :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact379 : TotallySeparatedSpace Empty :=
  propLogic5 _ _ _ fact376 fact378 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Empty)))
private theorem fact380 : DiscreteTopology Empty :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact381 : TopologyByExample.ScatteredSpace Empty :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Empty)))
private theorem fact382 : TopologyByExample.HasCountableDispersionSet Empty :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Empty)))
private theorem fact383 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact384 : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem fact385 : Finite Empty :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact386 : CompactSpace Empty :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact387 : LocallyCompactSpace Empty :=
  propLogic5 _ _ _ fact367 fact371 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (Empty)))
private theorem fact388 : SigmaCompactSpace Empty :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Empty)))
private theorem fact389 : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ
private theorem fact390 : ¬(TopologyByExample.HasIsolatedPoint Empty) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Empty)))
private theorem fact391 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact392 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h782 : (DiscreteTopology Empty) → (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) := by
      clear * -
      let X : Type _ := Empty
      intro h1
      let : DiscreteTopology Empty := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have h781 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := propLogic1 (DiscreteTopology Empty) (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) fact380 h782
    exact h781
private theorem fact394 : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact395 : TopologyByExample.FiniteDimensionalSpace Empty :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Empty)))
private theorem fact396 : TopologyByExample.CountableDimensionalSpace Empty :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Empty)))
private theorem fact397 : ParacompactSpace Empty :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (Empty)))
private theorem fact398 : T2Space Empty :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact399 : NormalSpace Empty :=
  propLogic12 _ _ _ fact397 fact398 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (Empty)))
private theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty :=
  propLogic11 _ _ _ fact399 fact395 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Empty)))
private theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace Empty :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Empty)))
private theorem fact402 : SecondCountableTopology Empty :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Empty)))
private theorem fact403 : TopologicalSpace.SeparableSpace Empty :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Empty)))
private theorem fact404 : ¬(PreconnectedSpace (sp5)) :=
  have _h804 : Nonempty (Set.Ico (0 : ℝ) 1) := condition268
  have _h805 : Nonempty (ℕ → ℕ) := condition273
  propLogic116 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact405 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h808 : Nonempty (Set.Ico (0 : ℝ) 1) := condition268
  have _h809 : Nonempty (ℕ → ℕ) := condition273
  propLogic116 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact406 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact83 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact407 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact408 : T1Space (sp5) :=
  propLogic50 _ _ _ Shared00.fact104 Shared03.fact68 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact409 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact112 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact410 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact411 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact119 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact412 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact120 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact122 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact414 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact88 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact415 : ¬(DiscreteTopology (sp5)) :=
  propLogic47 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact416 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact113 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact417 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic50 _ _ _ Shared00.fact102 Shared03.fact78 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact418 : ¬(ContractibleSpace (sp5)) :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact419 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact420 : ¬(CompactSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact421 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact422 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact92 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact423 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared00.fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact424 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic66 _ _ _ Shared00.fact105 Shared03.fact80 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h850 : Nonempty (Set.Ico (0 : ℝ) 1) := condition268
  have _h851 : Nonempty (ℕ → ℕ) := condition273
  propLogic222 _ _ _ Shared00.fact110 Shared03.fact83 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact427 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ Shared00.fact117 Shared03.fact91 Shared00.fact109 Shared03.fact79 fact271 («conditional_rule.sum-lc-nlc-symmetry» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact428 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact429 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic119 _ _ _ Shared03.fact87 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h862 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := ℕ → ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h861 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic236 (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared00.fact88 Shared03.fact81 Shared00.fact83 Shared03.fact41 h862
    exact h861
private theorem fact431 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic50 _ _ _ Shared00.fact92 Shared03.fact69 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact432 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact95 Shared03.fact64 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact433 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact101 Shared03.fact70 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact434 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact93 Shared03.fact59 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact435 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact121 Shared03.fact97 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact436 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact87 Shared03.fact44 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact437 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic50 _ _ _ Shared00.fact117 Shared03.fact91 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact438 : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.fixedPointProperty
private theorem fact439 : PreconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact440 : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.hasDispersionPoint
private theorem fact441 : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact442 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.isCompletelyMetrizableSpace
private theorem fact443 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact444 : ParacompactSpace TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact445 : T2Space TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact446 : NormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic12 _ _ _ fact444 fact445 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact447 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
private theorem fact448 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic0 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact449 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact450 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact451 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic8 _ _ _ fact446 fact450 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic8 _ _ _ fact441 fact451 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact453 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic24 _ _ _ fact441 fact445 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact454 : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.separableSpace
private theorem fact455 : SecondCountableTopology TopologyByExample.ErdosStar.Space :=
  propLogic10 _ _ _ fact443 fact454 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact456 : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact457 : CompletelyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact458 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic19 _ _ _ _ fact455 fact457 fact447 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact459 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact460 : ¬(DiscreteTopology TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact461 : ¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic237 _ _ _ _ fact442 fact453 fact460 (fun _ _ _ ↦ «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact462 : ¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic18 _ _ _ fact439 fact460 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact463 : ¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact464 : ¬(Countable TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space) :=
  propLogic25 _ _ _ fact455 fact464 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact466 : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space :=
  propLogic5 _ _ _ fact445 fact441 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact467 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact468 : ¬(ContractibleSpace TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact469 : RegularSpace TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact470 : T1Space TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact471 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic23 _ _ _ _ _ fact469 fact470 fact466 fact459 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact472 : ¬(CompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact473 : ¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic103 _ _ _ _ fact439 fact443 fact471 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact474 : ¬(Subsingleton TopologyByExample.ErdosStar.Space) :=
  propLogic3 _ _ fact460 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact475 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space :=
  propLogic22 _ _ _ _ _ fact439 fact445 fact466 fact474 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)) (h4 := h4))
private theorem fact476 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space) :=
  propLogic15 _ _ _ _ fact439 fact470 fact474 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact477 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic20 _ _ _ _ fact440 fact470 fact474 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact478 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact479 : BaireSpace TopologyByExample.ErdosStar.Space :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact480 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic121 _ _ _ _ _ fact439 fact455 fact479 fact477 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact481 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact482 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space) :=
  propLogic14 _ _ _ fact481 fact474 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact483 : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_rigid
private theorem fact484 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := by
  have h960 : (SecondCountableTopology TopologyByExample.ErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.ErdosStar.Space := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)
  have h957 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ErdosStar.Space) fact455 fact484 h960
  exact h957
private theorem fact486 : TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.fixedPointProperty
private theorem fact487 : PreconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact488 : TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.hasDispersionPoint
private theorem fact489 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
private theorem fact490 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact491 : RegularSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact492 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_dimAtMostOne
private theorem fact493 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact494 : ¬(IndiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact495 : ¬(PreirreducibleSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic94 _ _ _ fact491 fact494 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact496 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic203 _ _ _ _ fact488 fact495 fact493 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (h3 := h3))
private theorem fact497 : T2Space TopologyByExample.FiniteErdosStar.Space :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact498 : T1Space TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact497 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact499 : TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact488 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact500 : ¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic102 _ _ _ _ fact498 fact499 fact495 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact501 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic24 _ _ _ fact499 fact497 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact502 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.separableSpace
private theorem fact503 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := by
  have h990 : (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FiniteErdosStar.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.FiniteErdosStar.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)
  have h987 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := propLogic237 (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) (TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space) (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space) fact487 fact502 fact503 h990
  exact h987
private theorem fact505 : ¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space) :=
  propLogic4 _ _ fact504 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact506 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic18 _ _ _ fact487 fact505 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact507 : ¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact508 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic18 _ _ _ fact487 fact494 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact509 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic89 _ _ _ fact490 fact508 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact510 : TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic5 _ _ _ fact497 fact499 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact511 : TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact488 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact512 : ¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact513 : ¬(Subsingleton TopologyByExample.FiniteErdosStar.Space) :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact514 : ¬(CompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic187 _ _ _ _ fact497 fact499 fact513 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact515 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic21 _ _ _ _ fact497 fact499 fact513 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact516 : ¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact517 : ¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic23 _ _ _ _ _ fact491 fact498 fact510 fact508 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact518 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic22 _ _ _ _ _ fact487 fact497 fact510 fact513 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)) (h4 := h4))
private theorem fact519 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space) :=
  propLogic15 _ _ _ _ fact487 fact498 fact513 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact520 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic20 _ _ _ _ fact488 fact498 fact513 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact521 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic4 _ _ fact520 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact522 : SecondCountableTopology TopologyByExample.FiniteErdosStar.Space :=
  propLogic10 _ _ _ fact490 fact502 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact523 : BaireSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic2 _ _ fact489 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact524 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic121 _ _ _ _ _ fact487 fact522 fact523 fact520 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact525 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FiniteErdosStar.Space :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact526 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space) :=
  propLogic14 _ _ _ fact525 fact513 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact527 : ¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space) := TopologyByExample.FiniteErdosStar.not_rigid
private theorem fact528 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space := TopologyByExample.FiniteErdosStar.finiteDimensional
private theorem fact529 : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic68 _ _ _ _ fact528 fact522 fact491 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact530 : ParacompactSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact531 : NormalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic12 _ _ _ fact530 fact497 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact532 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
  propLogic11 _ _ _ fact531 fact528 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteErdosStar.Space)))
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨fact3, fact4, fact8, fact11, fact12, fact14, fact16, fact18, fact22, fact24, fact26, fact28, fact29, fact30, fact32, fact33, fact34, fact35, fact39, fact45, fact47, fact48, fact55, fact56, fact58, fact60, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact3) (dec_true fact4) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact39) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact53, fact69⟩, realises2⟩
-- 1000000000000001110011010000000: countable-power(dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (PreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (CompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (LocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact71, fact73, fact75, fact82, fact85, fact81, fact86, fact88, fact91, fact94, fact95, fact97, fact84, fact99, fact102, fact104, fact108, fact109, fact112, fact114, fact117, fact118, fact124, fact125, fact126, fact127, fact128, fact130, fact129, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (ℕ → (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  Core.mk_realises 11763713 (dec_true fact71) (dec_false fact73) (dec_false fact75) (dec_false fact82) (dec_false fact85) (dec_false fact81) (dec_false fact86) (dec_false fact88) (dec_false fact91) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact84) (dec_false fact99) (dec_false fact102) (dec_true fact104) (dec_true fact108) (dec_true fact109) (dec_false fact112) (dec_false fact114) (dec_true fact117) (dec_true fact118) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact129) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨fact120, fact123⟩, realises47⟩
-- 0010000000000000010000000000011: sum(disjoint-cubes, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact135, fact136, fact137, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact139, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact159, fact160, fact161, fact163, fact162, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  Core.mk_realises 1610743812 (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact139) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_true fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact168, fact169⟩, realises60⟩
-- 0010000000000000010100000000011: sum(sum(disjoint-cubes, finite-discrete), rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact171, fact172, fact173, fact174, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact175, fact184, fact185, fact186, fact187, fact189, fact190, fact191, fact192, fact193, fact197, fact198, fact199, fact201, fact200, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  Core.mk_realises 1611268100 (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact175) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact200) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact206, fact207⟩, realises66⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact209, fact210, Shared00.fact346, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact212, fact221, fact222, fact223, Shared00.fact343, fact188, Shared00.fact350, Shared00.fact338, fact224, fact225, Shared00.fact327, fact226, fact227, fact229, fact228, Shared00.fact333, Shared00.fact334, Shared00.fact330, Shared00.fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact209) (dec_false fact210) (dec_true Shared00.fact346) (dec_false fact211) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact212) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true Shared00.fact343) (dec_true fact188) (dec_false Shared00.fact350) (dec_true Shared00.fact338) (dec_false fact224) (dec_false fact225) (dec_false Shared00.fact327) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact228) (dec_false Shared00.fact333) (dec_false Shared00.fact334) (dec_true Shared00.fact330) (dec_true Shared00.fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨Shared00.fact319, Shared00.fact352⟩, realises68⟩
-- 1100000000001001110000000001111: extended-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (CompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) := ⟨fact2, fact1, fact5, fact230, fact232, fact13, fact15, fact17, fact21, fact23, fact25, fact27, fact233, fact9, fact31, fact36, fact235, fact66, fact38, fact44, fact236, fact237, fact238, fact239, fact57, fact59, fact240, fact241, fact242, fact243, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (TopologyByExample.ExtendedTopologistsSineCurve) = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  Core.mk_realises 2013499395 (dec_true fact2) (dec_true fact1) (dec_false fact5) (dec_false fact230) (dec_false fact232) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_true fact233) (dec_false fact9) (dec_false fact31) (dec_true fact36) (dec_true fact235) (dec_true fact66) (dec_false fact38) (dec_false fact44) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact57) (dec_false fact59) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_true fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ExtendedTopologistsSineCurve), inferInstance, ⟨fact40, fact68⟩, realises118⟩
-- 1000000000000001110011010001111: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) := ⟨fact70, fact72, fact74, fact92, fact246, fact80, fact83, fact87, fact90, fact249, fact250, fact96, fact247, fact98, fact101, fact103, fact107, fact251, fact253, fact254, fact116, fact115, fact255, fact100, fact258, fact259, fact260, fact261, fact262, fact263, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  Core.mk_realises 2025029633 (dec_true fact70) (dec_false fact72) (dec_false fact74) (dec_false fact92) (dec_false fact246) (dec_false fact80) (dec_false fact83) (dec_false fact87) (dec_false fact90) (dec_false fact249) (dec_false fact250) (dec_false fact96) (dec_false fact247) (dec_false fact98) (dec_false fact101) (dec_true fact103) (dec_true fact107) (dec_true fact251) (dec_false fact253) (dec_false fact254) (dec_true fact116) (dec_true fact115) (dec_false fact255) (dec_true fact100) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, ⟨fact119, fact122⟩, realises150⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared00.fact91, Shared00.fact90, Shared00.fact110, fact266, fact267, Shared00.fact112, Shared00.fact119, Shared00.fact120, Shared00.fact122, Shared00.fact115, Shared00.fact100, Shared00.fact113, Shared00.fact102, fact269, Shared00.fact97, Shared00.fact83, Shared00.fact109, Shared00.fact118, Shared00.fact111, Shared00.fact105, Shared00.fact106, fact270, fact271, fact272, Shared00.fact114, Shared00.fact88, Shared00.fact92, Shared00.fact95, Shared00.fact101, Shared00.fact93, Shared00.fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared00.fact91) (dec_true Shared00.fact90) (dec_true Shared00.fact110) (dec_false fact266) (dec_false fact267) (dec_false Shared00.fact112) (dec_false Shared00.fact119) (dec_false Shared00.fact120) (dec_false Shared00.fact122) (dec_false Shared00.fact115) (dec_false Shared00.fact100) (dec_false Shared00.fact113) (dec_true Shared00.fact102) (dec_true fact269) (dec_false Shared00.fact97) (dec_false Shared00.fact83) (dec_true Shared00.fact109) (dec_true Shared00.fact118) (dec_false Shared00.fact111) (dec_false Shared00.fact105) (dec_false Shared00.fact106) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false Shared00.fact114) (dec_true Shared00.fact88) (dec_true Shared00.fact92) (dec_true Shared00.fact95) (dec_true Shared00.fact101) (dec_true Shared00.fact93) (dec_true Shared00.fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared00.fact87, Shared00.fact117⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact277, fact278, fact279, fact280, fact285, fact284, fact287, fact289, fact291, fact292, fact293, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact304, fact306, fact308, fact309, fact311, fact312, fact313, fact316, fact318, fact320, fact322, fact324, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact285) (dec_false fact284) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_true fact316) (dec_true fact318) (dec_true fact320) (dec_true fact322) (dec_true fact324) (dec_true fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact328, fact330⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact332, fact333, Shared03.fact408, fact334, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, Shared03.fact401, Shared03.fact407, Shared03.fact411, fact348, Shared03.fact406, fact349, fact350, Shared03.fact403, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact332) (dec_false fact333) (dec_false Shared03.fact408) (dec_false fact334) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true Shared03.fact401) (dec_true Shared03.fact407) (dec_true Shared03.fact411) (dec_false fact348) (dec_true Shared03.fact406) (dec_false fact349) (dec_false fact350) (dec_true Shared03.fact403) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared03.fact402, Shared03.fact409⟩, realises181⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact108, Shared03.fact110, Shared02.fact27, fact359, fact360, Shared03.fact163, Shared03.fact140, Shared03.fact166, Shared03.fact146, Shared03.fact404, Shared03.fact98, Shared03.fact141, Shared02.fact20, Shared03.fact111, Shared03.fact121, Shared03.fact103, Shared03.fact131, Shared03.fact410, Shared02.fact32, Shared03.fact405, Shared03.fact125, Shared03.fact124, Shared03.fact139, Shared03.fact120, Shared02.fact36, Shared02.fact25, Shared03.fact138, Shared02.fact16, Shared02.fact17, Shared02.fact15, Shared02.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact108) (dec_false Shared03.fact110) (dec_true Shared02.fact27) (dec_false fact359) (dec_false fact360) (dec_true Shared03.fact163) (dec_true Shared03.fact140) (dec_true Shared03.fact166) (dec_true Shared03.fact146) (dec_true Shared03.fact404) (dec_true Shared03.fact98) (dec_true Shared03.fact141) (dec_true Shared02.fact20) (dec_false Shared03.fact111) (dec_false Shared03.fact121) (dec_true Shared03.fact103) (dec_true Shared03.fact131) (dec_true Shared03.fact410) (dec_false Shared02.fact32) (dec_true Shared03.fact405) (dec_true Shared03.fact125) (dec_true Shared03.fact124) (dec_true Shared03.fact139) (dec_true Shared03.fact120) (dec_false Shared02.fact36) (dec_true Shared02.fact25) (dec_true Shared03.fact138) (dec_true Shared02.fact16) (dec_true Shared02.fact17) (dec_true Shared02.fact15) (dec_true Shared02.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact99, Shared03.fact152⟩, realises188⟩
-- 1111011111111001111011101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (PreconnectedSpace Empty) ∧ (TopologyByExample.PathPreconnectedSpace Empty) ∧ (LocallyConnectedSpace Empty) ∧ (TopologyByExample.BiconnectedSpace Empty) ∧ (¬(TopologyByExample.HasDispersionPoint Empty)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Empty) ∧ (TotallyDisconnectedSpace Empty) ∧ (TotallySeparatedSpace Empty) ∧ (ZeroDimensionalSpace Empty) ∧ (TopologyByExample.ScatteredSpace Empty) ∧ (DiscreteTopology Empty) ∧ (TopologyByExample.PunctiformSpace Empty) ∧ (TopologyByExample.HasCountableDispersionSet Empty) ∧ (¬(ContractibleSpace Empty)) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (CompactSpace Empty) ∧ (LocallyCompactSpace Empty) ∧ (SigmaCompactSpace Empty) ∧ (TopologyByExample.NowhereLocallyCompactSpace Empty) ∧ (¬(TopologyByExample.HasIsolatedPoint Empty)) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.RigidSpace Empty) ∧ (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.FiniteDimensionalSpace Empty) ∧ (TopologyByExample.CountableDimensionalSpace Empty) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := ⟨fact363, fact365, fact367, fact362, fact368, fact370, fact374, fact379, fact376, fact381, fact380, fact369, fact382, fact383, fact384, fact386, fact387, fact388, fact375, fact390, fact372, fact391, fact392, fact373, fact377, fact393, fact371, fact394, fact395, fact396, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (Empty) = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  Core.mk_realises 2138546159 (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_true fact362) (dec_false fact368) (dec_true fact370) (dec_true fact374) (dec_true fact379) (dec_true fact376) (dec_true fact381) (dec_true fact380) (dec_true fact369) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_true fact375) (dec_false fact390) (dec_true fact372) (dec_true fact391) (dec_true fact392) (dec_false fact373) (dec_true fact377) (dec_true fact393) (dec_true fact371) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_true fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, ⟨fact401, fact403⟩, realises189⟩
-- 0000000000001000000000000111111: sum(half-open-interval, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) := ⟨fact404, fact405, fact406, fact407, fact410, fact409, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  Core.mk_realises 2113933312 (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact410) (dec_false fact409) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact436, fact437⟩, realises225⟩
-- 1001110000011010001000000000000: erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) := ⟨fact439, fact452, fact461, fact441, fact440, fact453, fact462, fact463, fact459, fact465, fact460, fact466, fact467, fact468, fact438, fact472, fact473, fact471, fact475, fact476, fact477, fact478, fact480, fact482, fact483, fact485, fact484, fact449, fact448, fact458, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.ErdosStar.Space) = (fun i ↦ (284729 : Nat).testBit i.val) :=
  Core.mk_realises 284729 (dec_true fact439) (dec_false fact452) (dec_false fact461) (dec_true fact441) (dec_true fact440) (dec_true fact453) (dec_false fact462) (dec_false fact463) (dec_false fact459) (dec_false fact465) (dec_false fact460) (dec_true fact466) (dec_true fact467) (dec_false fact468) (dec_true fact438) (dec_false fact472) (dec_false fact473) (dec_false fact471) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact483) (dec_false fact485) (dec_false fact484) (dec_false fact449) (dec_false fact448) (dec_false fact458) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (284729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosStar.Space), inferInstance, ⟨fact442, fact454⟩, realises235⟩
-- 1001110000011010001000000000111: finite-erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) := ⟨fact487, fact496, fact500, fact499, fact488, fact501, fact506, fact507, fact508, fact509, fact505, fact510, fact511, fact512, fact486, fact514, fact516, fact517, fact518, fact519, fact520, fact521, fact524, fact526, fact527, fact504, fact503, fact492, fact528, fact529, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow (TopologyByExample.FiniteErdosStar.Space) = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  Core.mk_realises 1879332921 (dec_true fact487) (dec_false fact496) (dec_false fact500) (dec_true fact499) (dec_true fact488) (dec_true fact501) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact505) (dec_true fact510) (dec_true fact511) (dec_false fact512) (dec_true fact486) (dec_false fact514) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact524) (dec_false fact526) (dec_false fact527) (dec_false fact504) (dec_false fact503) (dec_false fact492) (dec_true fact528) (dec_true fact529) (dec_true fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteErdosStar.Space), inferInstance, ⟨fact489, fact502⟩, realises236⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
