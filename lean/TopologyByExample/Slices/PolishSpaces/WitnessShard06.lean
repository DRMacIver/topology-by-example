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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RationalTangentDisc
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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
private noncomputable abbrev sp0 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev sp1 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)
private noncomputable abbrev sp2 := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp3 := (TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp4 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp5 := (TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp7 := ℕ → (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp8 := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
private theorem fact1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ _ fact2 Shared01.fact359 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic1 _ _ _ fact1 Shared01.fact358 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact8 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h11 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h13 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact10 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h17 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic135 _ _ _ fact10 Shared01.fact376 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic15 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h25 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h26 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact13 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h31 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h32 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact20 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact21 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic9 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h47 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h48 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic10 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic69 _ _ _ fact23 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact26 : ¬(DiscreteTopology (sp3)) :=
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic42 _ _ fact25 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic136 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h68 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h69 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact370 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(ContractibleSpace (sp3)) :=
  propLogic69 _ _ _ fact9 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem fact32 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic136 _ _ _ fact31 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(CompactSpace (sp3)) :=
  have _h76 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h77 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic67 _ _ _ Shared01.fact352 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(LocallyCompactSpace (sp3)) :=
  have _h80 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h81 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact371 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(SigmaCompactSpace (sp3)) :=
  have _h84 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h85 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic67 _ _ _ Shared01.fact351 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem fact37 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact38 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h91 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic14 _ _ fact37 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact39 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic107 _ _ _ fact38 Shared01.fact373 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact42 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact43 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic8 _ _ _ _ fact2 fact43 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic69 _ _ _ fact44 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h106 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h107 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic67 _ _ _ Shared01.fact378 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic137 _ _ _ fact46 fact39 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp3)) (h2 := h2))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact49 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact50 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact51 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic13 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact52 : SecondCountableTopology (sp3) :=
  propLogic1 _ _ _ fact51 Shared01.fact361 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic1 _ _ _ fact40 Shared01.fact353 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : BaireSpace (sp3) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic96 _ _ _ _ _ fact3 fact52 fact54 fact47 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h129 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h130 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic136 _ _ _ fact57 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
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
  have h133 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic98 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact1 fact19 h134
  exact h133
private theorem fact60 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h135 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h136 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic138 _ _ _ _ _ fact36 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h139 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h140 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic135 _ _ _ fact13 Shared01.fact377 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h143 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h144 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact368 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h147 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h148 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact367 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h151 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h152 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact363 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h155 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h156 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic108 _ _ _ Shared01.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact67 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic17 _ _ _ fact41 fact67 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact69 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic1 _ _ _ fact68 Shared01.fact360 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact70 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact71 : PreconnectedSpace (sp7) :=
  propLogic23 _ _ fact70 («conditional_rule.countable-power-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic32 _ _ fact72 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact74 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact75 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic220 _ _ _ fact74 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact76 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact77 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact78 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact79 : T1Space (sp7) :=
  propLogic23 _ _ fact78 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic32 _ _ fact80 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic19 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact83 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact84 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic74 _ _ _ fact83 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact85 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic32 _ _ fact83 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact87 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact88 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic32 _ _ fact87 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact89 : ¬(IndiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact90 : ¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ _ fact70 fact89 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic32 _ _ fact90 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact92 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact93 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic26 _ _ fact93 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact95 : ¬(DiscreteTopology (sp7)) :=
  propLogic26 _ _ fact93 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact97 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic30 _ _ fact96 («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact98 : ¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact99 : ¬(ContractibleSpace (sp7)) :=
  propLogic30 _ _ fact98 («conditional_rule.countable-power-contractible-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact100 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact100 fact93 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact102 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic71 _ _ _ _ fact101 («conditional_rule.countable-power-polish-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact103 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact104 : CompactSpace (sp7) :=
  propLogic23 _ _ fact103 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact105 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact106 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact107 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact108 : LocallyCompactSpace (sp7) :=
  propLogic28 _ _ _ fact107 fact103 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact109 : SigmaCompactSpace (sp7) :=
  propLogic29 _ _ fact103 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact110 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic29 _ _ fact103 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact111 : ¬(Subsingleton (sp7)) :=
  propLogic7 _ _ fact95 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic105 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-nowhere-locally-compact-implies-subsingleton» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h237 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h237
private theorem fact114 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  have _h238 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition113
  propLogic75 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact115 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact116 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact117 : TopologyByExample.HomogeneousSpace (sp7) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact118 : TopologyByExample.BihomogeneousSpace (sp7) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ _ fact76 fact106 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic23 _ _ fact119 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact121 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact122 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact123 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic23 _ _ fact122 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic2 _ _ _ _ _ _ fact120 fact123 fact71 fact108 fact75 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (sp7)))
private theorem fact125 : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) :=
  propLogic72 _ _ fact100 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h261 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition113
  propLogic76 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h264 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (PreconnectedSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : PreconnectedSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp7))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp7))
  have h263 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic12 (PreconnectedSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (LocallyConnectedSpace (sp7)) fact71 fact75 h264
  exact h263
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic223 _ _ _ fact83 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact129 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic25 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact130 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic24 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic250 _ _ _ _ _ fact77 fact80 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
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
private theorem fact135 : ¬(PreconnectedSpace (sp4)) :=
  have _h277 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h279 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h282 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h283 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : LocallyConnectedSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact262 Shared03.fact318 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact139 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ Shared02.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact140 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact141 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact271 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ Shared02.fact255 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact267 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact148 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact150 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact151 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : SigmaCompactSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact274 Shared03.fact347 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact153 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic107 _ _ _ Shared02.fact258 Shared00.fact369 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h322 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h323 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic150 _ _ _ _ _ Shared02.fact261 Shared03.fact311 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact157 : SecondCountableTopology (sp4) :=
  propLogic68 _ _ _ Shared02.fact259 Shared03.fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : T2Space (sp4) :=
  propLogic68 _ _ _ Shared02.fact269 Shared03.fact351 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact159 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic50 _ _ _ _ _ fact152 fact157 fact158 fact151 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact161 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic136 _ _ _ Shared02.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ Shared02.fact256 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h340 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h337 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact157 fact162 h340
  exact h337
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact254 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact165 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact253 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact252 Shared00.fact357 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact277 Shared00.fact387 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact247 Shared03.fact279 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact273 Shared03.fact340 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (sp8) := by
  have h355 : Nonempty TopologyByExample.DisjointCubes := condition133
  let : Nonempty TopologyByExample.DisjointCubes := h355
  have h354 : Nonempty (sp8) := inferInstance
  exact h354
private theorem fact171 : ¬(PreconnectedSpace (sp2)) :=
  have _h356 : Nonempty (sp8) := condition170
  have _h357 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact172 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h360 : Nonempty (sp8) := condition170
  have _h361 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : LocallyConnectedSpace (sp2) :=
  propLogic68 _ _ _ Shared00.fact538 Shared03.fact318 («conditional_rule.sum-locally-connected» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact175 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic67 _ _ _ Shared00.fact363 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact175 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact177 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact178 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact385 («conditional_rule.sum-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact386 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact382 («conditional_rule.sum-scattered» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(DiscreteTopology (sp2)) :=
  propLogic67 _ _ _ Shared00.fact359 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact380 («conditional_rule.sum-punctiform» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact186 : ¬(CompactSpace (sp2)) :=
  propLogic67 _ _ _ Shared03.fact270 («conditional_rule.sum-compact» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact187 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic67 _ _ _ Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : SigmaCompactSpace (sp8) :=
  propLogic63 _ _ _ Shared02.fact274 Shared03.fact421 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact189 : SigmaCompactSpace (sp2) :=
  propLogic68 _ _ _ fact188 Shared03.fact347 («conditional_rule.sum-sigma-compact» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic67 _ _ _ Shared03.fact322 («conditional_rule.sum-nowhere-locally-compact» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic189 _ _ _ Shared00.fact533 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h402 : Nonempty (sp8) := condition170
  have _h403 : Nonempty TopologyByExample.RationalTangentDisc := condition134
  propLogic150 _ _ _ _ _ Shared00.fact535 Shared03.fact311 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact194 : SecondCountableTopology (sp2) :=
  propLogic68 _ _ _ Shared00.fact543 Shared03.fact341 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : T2Space (sp8) :=
  propLogic63 _ _ _ Shared02.fact269 Shared02.fact354 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact196 : T2Space (sp2) :=
  propLogic68 _ _ _ fact195 Shared03.fact351 («conditional_rule.sum-t2» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact197 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ _ _ fact189 fact194 fact196 fact187 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic108 _ _ _ Shared00.fact381 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic67 _ _ _ Shared00.fact360 («conditional_rule.sum-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h422 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h419 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact194 fact200 h422
  exact h419
private theorem fact202 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic67 _ _ _ Shared00.fact358 («conditional_rule.sum-dim-at-most-one» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ Shared00.fact530 («conditional_rule.sum-finite-dimensional» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic68 _ _ _ Shared00.fact526 Shared00.fact357 («conditional_rule.sum-countable-dimensional» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic68 _ _ _ Shared00.fact554 Shared00.fact387 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic68 _ _ _ Shared00.fact518 Shared03.fact279 («conditional_rule.sum-completely-metrizable» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic68 _ _ _ Shared00.fact544 Shared03.fact340 («conditional_rule.sum-separable» (X := (sp8)) (Y := (TopologyByExample.RationalTangentDisc)))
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
private theorem fact209 : ¬(PreconnectedSpace (sp8)) :=
  have _h436 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h439 : Nonempty Bool := condition208
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h442 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h443 : Nonempty Bool := condition208
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact212 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic38 _ _ _ Shared02.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact275 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact215 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact271 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact216 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact219 : ¬(DiscreteTopology (sp8)) :=
  propLogic38 _ _ _ Shared02.fact255 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact267 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact221 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact222 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact223 : ¬(CompactSpace (sp8)) :=
  propLogic38 _ _ _ Shared02.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h472 : Nonempty TopologyByExample.DisjointCubes := condition133
  have _h473 : Nonempty Bool := condition208
  propLogic165 _ _ _ _ _ Shared02.fact271 Shared02.fact394 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact227 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic54 _ _ _ Shared02.fact268 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic38 _ _ _ Shared02.fact256 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h484 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h481 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) Shared00.fact543 fact228 h484
  exact h481
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic12 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact231 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h489 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic9 _ _ _ fact36 fact9 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic251 _ _ _ _ fact1 fact19 fact231 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (h3 := h3))
private theorem fact233 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem fact234 : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact235 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ _ fact234 fact37 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic2 _ _ _ _ _ _ fact40 fact68 fact2 fact235 fact5 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact239 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact240 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact241 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ _ _ _ fact66 fact234 fact43 fact233 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact242 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact243 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact242 fact51 fact234 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact244 : NormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic13 _ _ _ fact36 fact42 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic17 _ _ _ fact244 fact242 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact247 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact248 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic27 _ _ _ fact121 fact248 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact250 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact251 : SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h523 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h523
private theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) :=
  have _h524 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic27 _ _ _ fact116 fact250 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ _ _ _ _ fact119 fact122 fact70 fact107 fact74 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact256 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact257 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact258 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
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
  have h534 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) fact70 fact74 h535
  exact h534
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
private theorem fact261 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
private theorem fact262 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact263 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic5 _ _ _ _ fact262 fact121 fact105 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact264 : NormalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic13 _ _ _ fact103 fact77 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic17 _ _ _ fact264 fact262 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty (ℕ → Bool) := by
  have h545 : Nonempty (ℕ → Bool) := inferInstance
  exact h545
private theorem fact267 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h546 : Nonempty (ℕ → Bool) := condition266
  have _h547 : Nonempty Bool := condition208
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact268 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h550 : Nonempty (ℕ → Bool) := condition266
  have _h551 : Nonempty Bool := condition208
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact267 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact270 : T1Space ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact356 Shared02.fact355 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic151 _ _ _ Shared01.fact38 Shared01.fact37 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic105 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact273 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact398 Shared02.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact274 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact395 Shared02.fact394 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact275 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared01.fact76 Shared01.fact75 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact276 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact343 Shared02.fact342 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact385 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact278 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact347 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact279 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared01.fact51 Shared01.fact50 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact280 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact360 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact281 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact282 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact283 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h584 : Nonempty (ℕ → Bool) := condition266
  have _h585 : Nonempty Bool := condition208
  propLogic152 _ _ _ Shared03.fact413 Shared01.fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact285 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact286 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact287 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic54 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h594 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h593 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic227 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact393 Shared03.fact392 Shared02.fact327 Shared01.fact225 h594
    exact h593
private theorem fact289 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact333 Shared03.fact415 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact290 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact507 Shared01.fact220 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact291 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact510 Shared01.fact221 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact292 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact334 Shared01.fact219 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact520 Shared01.fact232 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic6 _ _ Shared03.fact412 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact295 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
private theorem fact296 : Subsingleton Empty := inferInstance
private theorem fact297 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact298 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact299 : TopologyByExample.ArcConnectedSpace Empty :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (Empty)))
private theorem fact300 : TopologyByExample.PathPreconnectedSpace Empty :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Empty)))
private theorem fact301 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact302 : LocallyConnectedSpace Empty :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Empty)))
private theorem fact303 : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
private theorem fact304 : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
private theorem fact305 : TopologyByExample.TotallyPathDisconnectedSpace Empty :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Empty)))
private theorem fact306 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact307 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact308 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact309 : TotallyDisconnectedSpace Empty :=
  propLogic252 _ _ _ _ fact306 fact307 fact308 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem fact310 : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
private theorem fact311 : ZeroDimensionalSpace Empty :=
  propLogic49 _ _ _ fact306 fact310 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (Empty)))
private theorem fact312 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact313 : T0Space Empty :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact314 : TotallySeparatedSpace Empty :=
  propLogic20 _ _ _ fact311 fact313 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Empty)))
private theorem fact315 : DiscreteTopology Empty :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact316 : TopologyByExample.ScatteredSpace Empty :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Empty)))
private theorem fact317 : TopologyByExample.HasCountableDispersionSet Empty :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Empty)))
private theorem fact318 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem fact320 : Finite Empty :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact321 : CompactSpace Empty :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact322 : LocallyCompactSpace Empty :=
  propLogic20 _ _ _ fact302 fact306 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (Empty)))
private theorem fact323 : SigmaCompactSpace Empty :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Empty)))
private theorem fact324 : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ
private theorem fact325 : ¬(TopologyByExample.HasIsolatedPoint Empty) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Empty)))
private theorem fact326 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h648 : (DiscreteTopology Empty) → (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) := by
      clear * -
      let X : Type _ := Empty
      intro h1
      let : DiscreteTopology Empty := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have h647 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := propLogic0 (DiscreteTopology Empty) (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) fact315 h648
    exact h647
private theorem fact329 : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace Empty :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Empty)))
private theorem fact331 : TopologyByExample.CountableDimensionalSpace Empty :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Empty)))
private theorem fact332 : ParacompactSpace Empty :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (Empty)))
private theorem fact333 : T2Space Empty :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact334 : NormalSpace Empty :=
  propLogic1 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (Empty)))
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty :=
  propLogic17 _ _ _ fact334 fact330 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Empty)))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace Empty :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Empty)))
private theorem fact337 : SecondCountableTopology Empty :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Empty)))
private theorem fact338 : TopologicalSpace.SeparableSpace Empty :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Empty)))
private theorem fact339 : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.fixedPointProperty
private theorem fact340 : PreconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact341 : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.hasDispersionPoint
private theorem fact342 : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.isCompletelyMetrizableSpace
private theorem fact344 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact345 : ParacompactSpace TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact346 : T2Space TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact347 : NormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic1 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact348 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
private theorem fact349 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic19 _ _ _ fact347 fact348 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact350 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact349 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact351 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact352 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic10 _ _ _ fact347 fact351 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic10 _ _ _ fact342 fact352 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact354 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogic49 _ _ _ fact342 fact346 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact355 : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.separableSpace
private theorem fact356 : SecondCountableTopology TopologyByExample.ErdosStar.Space :=
  propLogic13 _ _ _ fact344 fact355 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact357 : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact358 : CompletelyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact359 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic34 _ _ _ _ fact356 fact358 fact348 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact360 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic7 _ _ fact359 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact361 : ¬(DiscreteTopology TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact362 : ¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic97 _ _ _ _ fact343 fact354 fact361 (fun _ _ _ ↦ «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact363 : ¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic9 _ _ _ fact340 fact361 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact364 : ¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic7 _ _ fact363 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact365 : ¬(Countable TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact366 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space) :=
  propLogic27 _ _ _ fact356 fact365 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact367 : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space :=
  propLogic20 _ _ _ fact346 fact342 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact368 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact369 : ¬(ContractibleSpace TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact370 : RegularSpace TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact371 : T1Space TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact372 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic102 _ _ _ _ _ fact370 fact371 fact367 fact360 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact373 : ¬(CompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact374 : ¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogic106 _ _ _ _ fact340 fact344 fact372 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact375 : ¬(Subsingleton TopologyByExample.ErdosStar.Space) :=
  propLogic7 _ _ fact361 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact376 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space :=
  propLogic101 _ _ _ _ _ fact340 fact346 fact367 fact375 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)) (h4 := h4))
private theorem fact377 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space) :=
  propLogic8 _ _ _ _ fact340 fact371 fact375 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact378 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic95 _ _ _ _ fact341 fact371 fact375 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact379 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact380 : BaireSpace TopologyByExample.ErdosStar.Space :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact381 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogic96 _ _ _ _ _ fact340 fact356 fact380 fact378 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact382 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ErdosStar.Space :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact383 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space) :=
  propLogic16 _ _ _ fact382 fact375 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact384 : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_rigid
private theorem fact385 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) :=
  propLogic7 _ _ fact359 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := by
  have h752 : (SecondCountableTopology TopologyByExample.ErdosStar.Space) → (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.ErdosStar.Space := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)
  have h749 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ErdosStar.Space) fact356 fact385 h752
  exact h749
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic204 _ _ _ _ Shared01.fact235 Shared01.fact259 Shared01.fact240 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.FiniteErdosStar.Space)) (h3 := h3))
private theorem fact388 : ¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact389 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic6 _ _ Shared01.fact249 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact390 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FiniteErdosStar.Space :=
  propLogic0 _ _ Shared01.fact244 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact391 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space) :=
  propLogic16 _ _ _ fact390 Shared01.fact242 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nonempty ℕ := by
  have h765 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h765
  have h764 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h765
    exact (inferInstance))
  exact h764
private theorem fact393 : ¬(PreconnectedSpace (sp6)) :=
  have _h766 : Nonempty ℕ := condition392
  have _h767 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic38 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact394 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h770 : Nonempty ℕ := condition392
  have _h771 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic38 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact395 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h774 : Nonempty ℕ := condition392
  have _h775 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact74 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact396 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic151 _ _ _ Shared02.fact11 fact93 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact397 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact396 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact398 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h782 : Nonempty ℕ := condition392
  have _h783 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact80 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact399 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h786 : Nonempty ℕ := condition392
  have _h787 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact83 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact400 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h790 : Nonempty ℕ := condition392
  have _h791 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact87 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h794 : Nonempty ℕ := condition392
  have _h795 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact90 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact402 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h798 : Nonempty ℕ := condition392
  have _h799 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic48 _ _ _ fact249 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact403 : ¬(DiscreteTopology (sp6)) :=
  have _h802 : Nonempty ℕ := condition392
  propLogic42 _ _ fact250 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact404 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h805 : Nonempty ℕ := condition392
  have _h806 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic35 _ _ _ fact96 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact405 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  have _h809 : Nonempty ℕ := condition392
  have _h810 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic35 _ _ _ fact247 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact406 : ¬(ContractibleSpace (sp6)) :=
  propLogic38 _ _ _ Shared02.fact15 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact407 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic54 _ _ _ Shared02.fact33 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact408 : ¬(CompactSpace (sp6)) :=
  have _h817 : Nonempty ℕ := condition392
  have _h818 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic38 _ _ _ Shared03.fact106 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact409 : LocallyCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact96 fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact410 : SigmaCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact451 fact251 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact411 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact443 fact253 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact412 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic48 _ _ _ fact254 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact413 : TopologyByExample.HomogeneousSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact66 fact116 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact414 : TopologyByExample.BihomogeneousSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact42 fact115 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact415 : T2Space (sp6) :=
  propLogic33 _ _ _ Shared03.fact92 fact77 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact416 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ _ Shared03.fact436 fact121 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact417 : RegularSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact81 fact105 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact418 : BaireSpace ℕ :=
  propLogic3 _ _ Shared03.fact424 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
private theorem fact419 : TopologyByExample.KCSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact420 : TopologyByExample.WellFilteredSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact421 : BaireSpace (sp6) :=
  have _h846 : Nonempty ℕ := condition392
  have _h847 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic178 _ _ _ _ _ _ _ fact418 fact107 fact420 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact422 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic179 _ _ _ _ _ _ _ _ fact415 fact416 fact413 fact417 fact421 fact404 fact395 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp6)) (h7 := h7))
private theorem fact423 : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) :=
  propLogic33 _ _ _ Shared03.fact432 fact100 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact424 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h853 : Nonempty ℕ := condition392
  have _h854 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic54 _ _ _ Shared03.fact128 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact425 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h857 : Nonempty ℕ := condition392
  have _h858 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic45 _ _ _ _ _ fact103 fact259 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact426 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h861 : Nonempty ℕ := condition392
  have _h862 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  propLogic35 _ _ _ fact260 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact427 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic209 _ _ _ _ _ _ _ _ Shared03.fact85 fact261 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact428 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic210 _ _ _ _ _ _ _ _ Shared03.fact85 fact262 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact429 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact100 fact263 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact430 : NormalSpace (sp6) :=
  have _h872 : Nonempty ℕ := condition392
  propLogic211 _ _ _ Shared03.fact85 fact264 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact431 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic17 _ _ _ fact430 fact428 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact432 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact424 fact119 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact433 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact131 fact122 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition434 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h880 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h880
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty TopologyByExample.ErdosStar.Space := by
  have h882 : Nonempty TopologyByExample.ErdosStar.Space := ⟨TopologyByExample.ErdosStar.tip⟩
  exact h882
private theorem fact436 : ¬(PreconnectedSpace (sp1)) :=
  have _h881 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h883 : Nonempty TopologyByExample.ErdosStar.Space := condition435
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact437 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h886 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h887 : Nonempty TopologyByExample.ErdosStar.Space := condition435
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact438 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact439 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact440 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact439 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact441 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact394 fact354 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact442 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact443 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact445 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact446 : ¬(DiscreteTopology (sp1)) :=
  propLogic38 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact447 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact448 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic63 _ _ _ Shared01.fact411 fact368 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact449 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact437 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact450 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact451 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact452 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact374 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact453 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact372 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact454 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact455 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic52 _ _ _ Shared01.fact398 fact377 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact456 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h926 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h927 : Nonempty TopologyByExample.ErdosStar.Space := condition435
  propLogic225 _ _ _ _ _ Shared01.fact401 fact374 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact457 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact458 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic203 _ _ _ _ _ _ _ _ _ _ Shared01.fact422 fact355 Shared01.fact401 fact376 Shared00.fact13 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact459 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact460 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic35 _ _ _ fact384 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact461 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ _ Shared01.fact408 fact356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact462 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic38 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h942 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h937 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact461 fact462 h942
  exact h937
private theorem fact464 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic48 _ _ _ fact350 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact465 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact349 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact466 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact359 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact467 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact348 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact468 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact382 fact343 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact469 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact422 fact355 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h957 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h957
private theorem fact471 : ¬(PreconnectedSpace (sp0)) :=
  have _h956 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h958 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition470
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact472 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h961 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h962 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition470
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact473 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact474 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact471 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact475 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact474 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact476 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic63 _ _ _ Shared01.fact394 Shared01.fact272 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact477 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact478 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact480 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact481 : ¬(DiscreteTopology (sp0)) :=
  propLogic38 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact482 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact483 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic63 _ _ _ Shared01.fact411 Shared01.fact257 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact484 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact472 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact485 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact471 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact486 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact243 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact487 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact488 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact270 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact489 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic38 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact490 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic52 _ _ _ Shared01.fact398 Shared01.fact258 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact491 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1001 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition434
  have _h1002 : Nonempty TopologyByExample.FiniteErdosStar.Space := condition470
  propLogic225 _ _ _ _ _ Shared01.fact401 Shared01.fact261 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact492 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact493 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic203 _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared01.fact246 Shared01.fact401 Shared01.fact266 Shared00.fact13 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact494 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact492 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact495 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic35 _ _ _ Shared01.fact267 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact496 : SecondCountableTopology (sp0) :=
  propLogic63 _ _ _ Shared01.fact408 Shared01.fact247 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact497 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic38 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1017 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1012 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact496 fact497 h1017
  exact h1012
private theorem fact499 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic48 _ _ _ Shared01.fact239 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact500 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact19 Shared01.fact251 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact501 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact20 Shared01.fact253 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact502 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic63 _ _ _ Shared00.fact36 Shared01.fact274 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact503 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic63 _ _ _ Shared01.fact382 Shared01.fact233 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact504 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic63 _ _ _ Shared01.fact422 Shared01.fact246 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact505 : PreconnectedSpace (sp5) :=
  propLogic1 _ _ _ fact70 Shared00.fact438 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition506 : Nonempty (ℕ → ℝ) := by
  have h1034 : Nonempty (ℕ → ℝ) := inferInstance
  exact h1034
private theorem fact507 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1033 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1035 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact72 («conditional_rule.product-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact508 : ¬(LocallyConnectedSpace (sp5)) :=
  have _h1038 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1039 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact74 («conditional_rule.product-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact509 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic135 _ _ _ fact93 Shared00.fact457 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact510 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact509 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact511 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h1046 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1047 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact80 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact512 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h1050 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1051 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact83 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact513 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h1054 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1055 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact87 («conditional_rule.product-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact514 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1058 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1059 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact90 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact515 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h1062 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1063 : Nonempty (ℕ → ℝ) := condition506
  propLogic69 _ _ _ fact249 («conditional_rule.product-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact516 : ¬(DiscreteTopology (sp5)) :=
  have _h1066 : Nonempty (ℕ → ℝ) := condition506
  propLogic42 _ _ fact250 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact517 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h1069 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1070 : Nonempty (ℕ → ℝ) := condition506
  propLogic136 _ _ _ fact96 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact518 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  have _h1073 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1074 : Nonempty (ℕ → ℝ) := condition506
  propLogic136 _ _ _ fact247 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact519 : ¬(ContractibleSpace (sp5)) :=
  propLogic69 _ _ _ fact98 («conditional_rule.product-contractible» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact520 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic136 _ _ _ fact101 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact521 : ¬(CompactSpace (sp5)) :=
  have _h1081 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1082 : Nonempty (ℕ → ℝ) := condition506
  propLogic67 _ _ _ Shared00.fact435 («conditional_rule.product-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact522 : ¬(LocallyCompactSpace (sp5)) :=
  have _h1085 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1086 : Nonempty (ℕ → ℝ) := condition506
  propLogic108 _ _ _ Shared00.fact449 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact523 : ¬(SigmaCompactSpace (sp5)) :=
  have _h1089 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1090 : Nonempty (ℕ → ℝ) := condition506
  propLogic67 _ _ _ Shared00.fact456 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact524 : TopologyByExample.NowhereLocallyCompactSpace (sp5) :=
  propLogic134 _ _ _ Shared00.fact446 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact525 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic69 _ _ _ fact254 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact526 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic1 _ _ _ fact116 Shared00.fact448 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact527 : TopologyByExample.BihomogeneousSpace (sp5) :=
  propLogic1 _ _ _ fact115 Shared00.fact434 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact528 : T2Space (ℕ → ℝ) :=
  propLogic59 _ _ Shared02.fact489 («conditional_rule.countable-power-t2» (X := (ℝ)))
private theorem fact529 : T2Space (sp5) :=
  propLogic1 _ _ _ fact77 fact528 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact530 : SecondCountableTopology (sp5) :=
  propLogic1 _ _ _ fact121 Shared00.fact454 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact531 : RegularSpace (ℕ → ℝ) :=
  propLogic59 _ _ Shared03.fact256 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact532 : RegularSpace (sp5) :=
  propLogic1 _ _ _ fact105 fact531 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact533 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic1 _ _ _ fact119 Shared00.fact437 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact534 : BaireSpace (sp5) :=
  propLogic3 _ _ fact533 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp5)))
private theorem fact535 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic179 _ _ _ _ _ _ _ _ fact529 fact530 fact526 fact532 fact534 fact517 fact508 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp5)) (h7 := h7))
private theorem fact536 : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) :=
  propLogic1 _ _ _ fact100 Shared00.fact433 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact537 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h1119 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1120 : Nonempty (ℕ → ℝ) := condition506
  propLogic136 _ _ _ fact258 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact538 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h1123 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1124 : Nonempty (ℕ → ℝ) := condition506
  propLogic138 _ _ _ _ _ fact103 fact259 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact539 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h1127 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1128 : Nonempty (ℕ → ℝ) := condition506
  propLogic135 _ _ _ fact80 Shared00.fact459 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact540 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h1131 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1132 : Nonempty (ℕ → ℝ) := condition506
  propLogic108 _ _ _ Shared00.fact442 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact541 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  have _h1135 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1136 : Nonempty (ℕ → ℝ) := condition506
  propLogic108 _ _ _ Shared00.fact441 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact542 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  have _h1139 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1140 : Nonempty (ℕ → ℝ) := condition506
  propLogic108 _ _ _ Shared00.fact440 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact543 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  have _h1143 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition252
  have _h1144 : Nonempty (ℕ → ℝ) := condition506
  propLogic108 _ _ _ Shared00.fact461 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact544 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic1 _ _ _ fact122 Shared00.fact455 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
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
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact209, fact210, Shared00.fact538, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact212, fact221, fact222, fact223, Shared00.fact535, fact188, Shared00.fact542, Shared00.fact533, fact224, fact225, Shared00.fact523, fact226, fact227, fact229, fact228, Shared00.fact529, Shared00.fact530, Shared00.fact526, Shared00.fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact209) (dec_false fact210) (dec_true Shared00.fact538) (dec_false fact211) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact212) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true Shared00.fact535) (dec_true fact188) (dec_false Shared00.fact542) (dec_true Shared00.fact533) (dec_false fact224) (dec_false fact225) (dec_false Shared00.fact523) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact228) (dec_false Shared00.fact529) (dec_false Shared00.fact530) (dec_true Shared00.fact526) (dec_true Shared00.fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨Shared00.fact518, Shared00.fact544⟩, realises68⟩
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
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact267, fact268, Shared03.fact414, fact269, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, Shared03.fact394, Shared03.fact410, Shared03.fact422, fact283, Shared03.fact406, fact284, fact285, Shared03.fact402, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact267) (dec_false fact268) (dec_false Shared03.fact414) (dec_false fact269) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_true Shared03.fact394) (dec_true Shared03.fact410) (dec_true Shared03.fact422) (dec_false fact283) (dec_true Shared03.fact406) (dec_false fact284) (dec_false fact285) (dec_true Shared03.fact402) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared03.fact398, Shared03.fact419⟩, realises181⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact412, Shared01.fact14, Shared01.fact226, fact294, fact295, Shared02.fact397, Shared02.fact394, Shared01.fact75, Shared02.fact342, Shared03.fact403, Shared03.fact395, Shared01.fact50, Shared01.fact223, Shared01.fact15, Shared01.fact25, Shared03.fact392, Shared03.fact408, Shared03.fact421, Shared01.fact229, Shared03.fact405, Shared02.fact364, Shared02.fact363, Shared03.fact401, Shared03.fact404, Shared01.fact230, Shared01.fact225, Shared03.fact415, Shared01.fact220, Shared01.fact221, Shared01.fact219, Shared01.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact412) (dec_false Shared01.fact14) (dec_true Shared01.fact226) (dec_false fact294) (dec_false fact295) (dec_true Shared02.fact397) (dec_true Shared02.fact394) (dec_true Shared01.fact75) (dec_true Shared02.fact342) (dec_true Shared03.fact403) (dec_true Shared03.fact395) (dec_true Shared01.fact50) (dec_true Shared01.fact223) (dec_false Shared01.fact15) (dec_false Shared01.fact25) (dec_true Shared03.fact392) (dec_true Shared03.fact408) (dec_true Shared03.fact421) (dec_false Shared01.fact229) (dec_true Shared03.fact405) (dec_true Shared02.fact364) (dec_true Shared02.fact363) (dec_true Shared03.fact401) (dec_true Shared03.fact404) (dec_false Shared01.fact230) (dec_true Shared01.fact225) (dec_true Shared03.fact415) (dec_true Shared01.fact220) (dec_true Shared01.fact221) (dec_true Shared01.fact219) (dec_true Shared01.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact396, Shared03.fact417⟩, realises188⟩
-- 1111011111111001111011101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (PreconnectedSpace Empty) ∧ (TopologyByExample.PathPreconnectedSpace Empty) ∧ (LocallyConnectedSpace Empty) ∧ (TopologyByExample.BiconnectedSpace Empty) ∧ (¬(TopologyByExample.HasDispersionPoint Empty)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Empty) ∧ (TotallyDisconnectedSpace Empty) ∧ (TotallySeparatedSpace Empty) ∧ (ZeroDimensionalSpace Empty) ∧ (TopologyByExample.ScatteredSpace Empty) ∧ (DiscreteTopology Empty) ∧ (TopologyByExample.PunctiformSpace Empty) ∧ (TopologyByExample.HasCountableDispersionSet Empty) ∧ (¬(ContractibleSpace Empty)) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (CompactSpace Empty) ∧ (LocallyCompactSpace Empty) ∧ (SigmaCompactSpace Empty) ∧ (TopologyByExample.NowhereLocallyCompactSpace Empty) ∧ (¬(TopologyByExample.HasIsolatedPoint Empty)) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.RigidSpace Empty) ∧ (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.FiniteDimensionalSpace Empty) ∧ (TopologyByExample.CountableDimensionalSpace Empty) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := ⟨fact298, fact300, fact302, fact297, fact303, fact305, fact309, fact314, fact311, fact316, fact315, fact304, fact317, fact318, fact319, fact321, fact322, fact323, fact310, fact325, fact307, fact326, fact327, fact308, fact312, fact328, fact306, fact329, fact330, fact331, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (Empty) = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  Core.mk_realises 2138546159 (dec_true fact298) (dec_true fact300) (dec_true fact302) (dec_true fact297) (dec_false fact303) (dec_true fact305) (dec_true fact309) (dec_true fact314) (dec_true fact311) (dec_true fact316) (dec_true fact315) (dec_true fact304) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact310) (dec_false fact325) (dec_true fact307) (dec_true fact326) (dec_true fact327) (dec_false fact308) (dec_true fact312) (dec_true fact328) (dec_true fact306) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, ⟨fact336, fact338⟩, realises189⟩
-- 1001110000011010001000000000000: erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) := ⟨fact340, fact353, fact362, fact342, fact341, fact354, fact363, fact364, fact360, fact366, fact361, fact367, fact368, fact369, fact339, fact373, fact374, fact372, fact376, fact377, fact378, fact379, fact381, fact383, fact384, fact386, fact385, fact350, fact349, fact359, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.ErdosStar.Space) = (fun i ↦ (284729 : Nat).testBit i.val) :=
  Core.mk_realises 284729 (dec_true fact340) (dec_false fact353) (dec_false fact362) (dec_true fact342) (dec_true fact341) (dec_true fact354) (dec_false fact363) (dec_false fact364) (dec_false fact360) (dec_false fact366) (dec_false fact361) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_true fact339) (dec_false fact373) (dec_false fact374) (dec_false fact372) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_false fact383) (dec_false fact384) (dec_false fact386) (dec_false fact385) (dec_false fact350) (dec_false fact349) (dec_false fact359) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (284729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosStar.Space), inferInstance, ⟨fact343, fact355⟩, realises235⟩
-- 1001110000011010001000000000111: finite-erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) := ⟨Shared01.fact245, fact387, Shared01.fact262, Shared01.fact236, Shared01.fact235, Shared01.fact272, Shared01.fact271, Shared01.fact273, Shared01.fact268, Shared01.fact269, Shared01.fact256, Shared01.fact265, Shared01.fact257, fact388, Shared01.fact244, Shared01.fact243, Shared01.fact261, Shared01.fact270, Shared01.fact266, Shared01.fact258, Shared01.fact249, fact389, Shared01.fact250, fact391, Shared01.fact267, Shared01.fact255, Shared01.fact254, Shared01.fact239, Shared01.fact251, Shared01.fact253, Shared01.fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow (TopologyByExample.FiniteErdosStar.Space) = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  Core.mk_realises 1879332921 (dec_true Shared01.fact245) (dec_false fact387) (dec_false Shared01.fact262) (dec_true Shared01.fact236) (dec_true Shared01.fact235) (dec_true Shared01.fact272) (dec_false Shared01.fact271) (dec_false Shared01.fact273) (dec_false Shared01.fact268) (dec_false Shared01.fact269) (dec_false Shared01.fact256) (dec_true Shared01.fact265) (dec_true Shared01.fact257) (dec_false fact388) (dec_true Shared01.fact244) (dec_false Shared01.fact243) (dec_false Shared01.fact261) (dec_false Shared01.fact270) (dec_true Shared01.fact266) (dec_false Shared01.fact258) (dec_false Shared01.fact249) (dec_false fact389) (dec_false Shared01.fact250) (dec_false fact391) (dec_false Shared01.fact267) (dec_false Shared01.fact255) (dec_false Shared01.fact254) (dec_false Shared01.fact239) (dec_true Shared01.fact251) (dec_true Shared01.fact253) (dec_true Shared01.fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteErdosStar.Space), inferInstance, ⟨Shared01.fact233, Shared01.fact246⟩, realises236⟩
-- 0000000000000000110011010001111: product(discrete-naturals, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) := ⟨fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (2024996864 : Nat).testBit i.val) :=
  Core.mk_realises 2024996864 (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact414) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_true fact431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2024996864 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨fact432, fact433⟩, realises239⟩
-- 0000010000001000000000000000000: sum(arcless-hereditarily-decomposable-continuum, erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) := ⟨fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact463, fact462, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact463) (dec_false fact462) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)), inferInstance, ⟨fact468, fact469⟩, realises248⟩
-- 0000010000001000000000000000111: sum(arcless-hereditarily-decomposable-continuum, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact498, fact497, fact499, fact500, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879052320 : Nat).testBit i.val) :=
  Core.mk_realises 1879052320 (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact498) (dec_false fact497) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_true fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879052320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact503, fact504⟩, realises250⟩
-- 1000000000000000001011010000000: product(dyadic-solenoid, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (PreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), @OrderTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) := ⟨fact505, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) = (fun i ↦ (11796481 : Nat).testBit i.val) :=
  Core.mk_realises 11796481 (dec_true fact505) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_true fact526) (dec_true fact527) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11796481 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), inferInstance, ⟨fact533, fact544⟩, realises261⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
