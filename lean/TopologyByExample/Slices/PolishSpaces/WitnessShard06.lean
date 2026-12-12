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
import TopologyByExample.Theorems.EuclideanEmbedding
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
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact2 Shared01.fact368 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact1 Shared01.fact367 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic76 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact10 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h17 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic120 _ _ _ fact10 Shared01.fact390 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic15 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h25 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h26 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic76 _ _ _ fact13 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h31 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h32 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic76 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h38 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic76 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact20 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact21 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic9 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h47 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h48 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic76 _ _ _ fact21 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic10 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic76 _ _ _ fact23 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact26 : ¬(DiscreteTopology (sp1)) :=
  have _h59 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic95 _ _ fact25 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h65 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic121 _ _ _ fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact30 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact31 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact32 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact33 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic8 _ _ _ _ fact2 fact33 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact35 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h78 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h79 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ _ _ fact30 fact33 fact34 Shared01.fact395 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(ContractibleSpace (sp1)) :=
  propLogic76 _ _ _ fact9 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem fact38 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic121 _ _ _ fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(CompactSpace (sp1)) :=
  have _h86 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h87 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic74 _ _ _ Shared01.fact361 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(LocallyCompactSpace (sp1)) :=
  have _h90 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h91 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared01.fact386 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(SigmaCompactSpace (sp1)) :=
  have _h94 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h95 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic74 _ _ _ Shared01.fact360 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem fact43 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ _ _ _ fact32 fact30 fact43 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic103 _ _ _ fact44 Shared01.fact388 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic76 _ _ _ fact34 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h108 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic74 _ _ _ Shared01.fact397 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic123 _ _ _ fact47 fact45 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact50 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact51 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact52 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ fact51 Shared01.fact373 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ fact29 Shared01.fact362 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : BaireSpace (sp1) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic124 _ _ _ _ _ fact3 fact52 fact54 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h126 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h127 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic121 _ _ _ fact57 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h131 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h130 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic106 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact1 fact19 h131
  exact h130
private theorem fact60 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h132 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h133 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic125 _ _ _ _ _ fact42 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h136 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h137 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic120 _ _ _ fact13 Shared01.fact391 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h140 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h141 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared01.fact380 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h144 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h145 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared01.fact379 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h148 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h149 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared01.fact375 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h152 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition6
  have _h153 : Nonempty TopologyByExample.RigidRealPower := condition7
  propLogic119 _ _ _ Shared01.fact374 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact67 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ fact66 Shared01.fact370 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact69 : PreconnectedSpace (sp3) :=
  propLogic49 _ _ fact68 («conditional_rule.countable-power-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  propLogic62 _ _ fact70 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact72 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact73 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic221 _ _ _ fact72 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact74 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact75 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact76 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact77 : T1Space (sp3) :=
  propLogic49 _ _ fact76 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact78 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic62 _ _ fact78 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact80 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ _ fact77 fact79 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact81 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact82 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic87 _ _ _ fact81 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact84 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic62 _ _ fact81 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact85 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact86 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic62 _ _ fact85 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact87 : ¬(IndiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact88 : ¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ _ fact68 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ fact88 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact91 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic53 _ _ fact91 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact93 : ¬(DiscreteTopology (sp3)) :=
  propLogic53 _ _ fact91 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact94 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact95 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact96 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact97 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact96 fact91 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic81 _ _ _ _ fact97 («conditional_rule.countable-power-polish-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact99 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact100 : CompactSpace (sp3) :=
  propLogic49 _ _ fact99 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact101 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact102 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact103 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact104 : LocallyCompactSpace (sp3) :=
  propLogic56 _ _ _ fact103 fact99 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact105 : SigmaCompactSpace (sp3) :=
  propLogic58 _ _ fact99 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact106 : T2Space (sp3) :=
  propLogic49 _ _ fact75 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ _ fact74 fact102 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic49 _ _ fact107 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact109 : BaireSpace (sp3) :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp3)))
private theorem fact110 : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) :=
  propLogic128 _ _ fact96 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic82 _ _ _ _ _ fact106 fact109 fact105 fact110 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h232 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h232
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  have _h233 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition112
  propLogic88 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact114 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact115 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact116 : TopologyByExample.HomogeneousSpace (sp3) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact117 : TopologyByExample.BihomogeneousSpace (sp3) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact118 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact119 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact120 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic49 _ _ fact119 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ _ _ _ fact108 fact120 fact69 fact104 fact73 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (sp3)))
private theorem fact122 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h250 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition112
  propLogic89 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h253 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (PreconnectedSpace (sp3)) → (LocallyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : PreconnectedSpace (sp3) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp3))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp3))
  have h252 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic12 (PreconnectedSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (LocallyConnectedSpace (sp3)) fact69 fact73 h253
  exact h252
private theorem fact124 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic224 _ _ _ fact81 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact125 : NormalSpace (sp3) :=
  propLogic13 _ _ _ fact100 fact106 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (sp3)))
private theorem fact126 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic225 _ _ _ fact75 fact78 («conditional_rule.countable-power-not-wid-of-not-tpd» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact127 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic24 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp3)))
private theorem fact128 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp3)))
private theorem fact129 : SecondCountableTopology (sp3) :=
  propLogic49 _ _ fact118 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact130 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic49 _ _ fact74 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact131 : PerfectlyNormalSpace (sp3) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp3)))
private theorem fact132 : CompletelyNormalSpace (sp3) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp3)))
private theorem fact133 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic86 _ _ _ _ fact129 fact132 fact126 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.DisjointCubes := by
  have h275 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h277 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h277
private theorem fact136 : ¬(PreconnectedSpace (sp2)) :=
  have _h276 : Nonempty TopologyByExample.DisjointCubes := condition134
  have _h278 : Nonempty TopologyByExample.RationalTangentDisc := condition135
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h281 : Nonempty TopologyByExample.DisjointCubes := condition134
  have _h282 : Nonempty TopologyByExample.RationalTangentDisc := condition135
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : LocallyConnectedSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact17 Shared02.fact225 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic76 _ _ _ Shared02.fact12 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact31 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact28 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact32 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact34 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact29 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact147 : ¬(DiscreteTopology (sp2)) :=
  propLogic76 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact148 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact25 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact149 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact151 : ¬(CompactSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic74 _ _ _ Shared02.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact153 : SigmaCompactSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact21 Shared02.fact251 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact24 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic103 _ _ _ Shared02.fact13 Shared00.fact325 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h321 : Nonempty TopologyByExample.DisjointCubes := condition134
  have _h322 : Nonempty TopologyByExample.RationalTangentDisc := condition135
  propLogic226 _ _ _ _ _ Shared02.fact16 Shared02.fact220 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact158 : SecondCountableTopology (sp2) :=
  propLogic75 _ _ _ Shared02.fact14 Shared02.fact246 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact159 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic74 _ _ _ Shared00.fact336 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic113 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic121 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic76 _ _ _ Shared02.fact11 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h339 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h336 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact158 fact163 h339
  exact h336
private theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact9 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact8 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact7 Shared00.fact313 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact168 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact33 Shared00.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact0 Shared02.fact168 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic75 _ _ _ Shared02.fact30 Shared02.fact245 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h354 : Nonempty TopologyByExample.DisjointCubes := condition134
  let : Nonempty TopologyByExample.DisjointCubes := h354
  have h353 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h353
private theorem fact172 : ¬(PreconnectedSpace (sp0)) :=
  have _h355 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition171
  have _h356 : Nonempty TopologyByExample.RationalTangentDisc := condition135
  propLogic102 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact173 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h359 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition171
  have _h360 : Nonempty TopologyByExample.RationalTangentDisc := condition135
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact174 : LocallyConnectedSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact446 Shared02.fact225 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact175 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact176 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic74 _ _ _ Shared00.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact176 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic74 _ _ _ Shared02.fact211 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact179 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact343 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact180 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact344 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact346 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact340 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact183 : ¬(DiscreteTopology (sp0)) :=
  propLogic74 _ _ _ Shared02.fact210 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact184 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact338 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact185 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact186 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact172 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact187 : ¬(CompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared02.fact172 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact188 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared02.fact220 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : SigmaCompactSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact459 Shared02.fact251 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared02.fact231 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact191 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic169 _ _ _ Shared00.fact441 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic170 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact441 Shared02.fact210 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact194 : SecondCountableTopology (sp0) :=
  propLogic75 _ _ _ Shared00.fact456 Shared02.fact246 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact336 («conditional_rule.sum-open-orbits» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic113 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact197 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact198 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ Shared00.fact339 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic74 _ _ _ Shared00.fact316 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h415 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h412 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact194 fact199 h415
  exact h412
private theorem fact201 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic74 _ _ _ Shared00.fact314 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic76 _ _ _ Shared00.fact438 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact203 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact434 Shared00.fact313 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact469 Shared00.fact345 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact426 Shared02.fact168 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact206 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic75 _ _ _ Shared00.fact457 Shared02.fact245 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact207 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic12 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact208 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact209 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem fact210 : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact211 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact212 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic1 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact213 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem fact214 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic124 _ _ _ _ _ fact2 fact51 fact30 fact213 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact218 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ _ _ _ fact43 fact210 fact33 fact209 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact219 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact219 fact51 fact210 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact221 : NormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic13 _ _ _ fact42 fact32 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact222 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic17 _ _ _ fact221 fact219 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact223 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact224 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact225 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact226 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact227 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact228 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact229 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic106 _ _ _ fact225 fact229 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact231 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact232 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic59 _ _ _ fact226 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact233 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic9 _ _ _ fact224 fact229 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact234 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact235 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact236 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact237 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact238 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic22 _ _ _ _ _ fact235 fact237 fact236 fact228 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic20 _ _ _ fact225 fact229 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact240 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact241 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact242 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact243 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact244 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact245 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact246 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact247 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact248 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact249 : BaireSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact248 fact244 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition250 : Nonempty TopologyByExample.HawaiianEarring := by
  have h494 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h494
private theorem fact251 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h495 : Nonempty TopologyByExample.HawaiianEarring := condition250
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  propLogic14 _ _ _ _ _ fact237 fact249 fact247 fact251 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact253 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic8 _ _ _ _ fact224 fact253 fact251 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact257 : TopologyByExample.EuclideanEmbeddable TopologyByExample.HawaiianEarring := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact258 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact259 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogic15 _ _ _ fact224 fact255 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact260 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic113 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact263 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact264 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ _ _ _ fact247 fact244 fact253 fact241 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact265 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact266 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic5 _ _ _ _ fact265 fact258 fact244 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact267 : NormalSpace TopologyByExample.HawaiianEarring :=
  propLogic13 _ _ _ fact235 fact237 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic17 _ _ _ fact267 fact265 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact236 fact245 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact270 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact271 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact273 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact274 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic19 _ _ _ fact118 fact273 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact275 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact276 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact277 : ¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact278 : SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact279 : CountablyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact280 : BaireSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ _ fact279 fact101 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact281 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic82 _ _ _ _ _ fact75 fact280 fact278 fact96 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact282 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic19 _ _ _ fact115 fact275 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ _ _ _ _ fact107 fact119 fact68 fact103 fact72 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact284 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact285 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact286 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := by
  have h555 : (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) → (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DyadicSolenoid.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)
  have h554 : ¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) (∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) fact68 fact72 h555
  exact h554
private theorem fact288 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
private theorem fact289 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
private theorem fact290 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact291 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic5 _ _ _ _ fact290 fact118 fact101 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact292 : NormalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic13 _ _ _ fact99 fact75 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic17 _ _ _ fact292 fact290 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact294 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ _ Shared03.fact188 Shared03.fact205 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact295 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact296 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact297 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ fact296 Shared03.fact205 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact298 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared03.fact198 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h573 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h573
private theorem fact300 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h574 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  propLogic13 _ _ _ Shared03.fact197 Shared03.fact198 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact303 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic124 _ _ _ _ _ Shared03.fact197 Shared03.fact216 Shared03.fact193 fact301 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact304 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact305 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact306 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ Shared03.fact198 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h588 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h587 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic3 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact305 h588
    exact h587
private theorem fact309 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic61 _ _ _ _ Shared03.fact216 fact308 Shared03.fact199 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty (ℕ → ℕ) := by
  have h591 : Nonempty (ℕ → ℕ) := inferInstance
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty ℝ := by
  have h595 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty (ℝ ⊕ ℝ) := by
  have h596 : Nonempty ℝ := condition311
  let : Nonempty ℝ := h596
  have h594 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition313 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h597 : Nonempty (ℝ ⊕ ℝ) := condition312
  let : Nonempty (ℝ ⊕ ℝ) := h597
  have h593 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h593
private theorem fact314 : ¬(PreconnectedSpace (sp6)) :=
  have _h592 : Nonempty (ℕ → ℕ) := condition310
  have _h598 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition313
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact315 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h601 : Nonempty (ℕ → ℕ) := condition310
  have _h602 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition313
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact316 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact317 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact318 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact362 Shared03.fact362 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact319 : T1Space (sp6) :=
  propLogic63 _ _ _ Shared03.fact34 fact318 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact320 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact366 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact321 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic66 _ _ _ fact320 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact322 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic24 _ _ _ fact319 fact321 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact323 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact364 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact324 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic66 _ _ _ fact323 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact325 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact368 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact326 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic66 _ _ _ fact325 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact327 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact374 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic66 _ _ _ fact327 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact330 : ¬(DiscreteTopology (sp6)) :=
  propLogic55 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact331 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact355 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact332 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic66 _ _ _ fact331 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact333 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact335 Shared03.fact335 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact334 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic63 _ _ _ Shared03.fact44 fact333 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact335 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact336 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact314 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact337 : ¬(CompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact338 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact339 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact340 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact353 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact341 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic66 _ _ _ fact340 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact342 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic229 _ _ Shared03.fact346 Shared03.fact346 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact343 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic68 _ _ _ Shared03.fact45 fact342 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact344 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact351 Shared03.fact351 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact345 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h663 : Nonempty (ℕ → ℕ) := condition310
  have _h664 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := condition313
  propLogic139 _ _ _ Shared03.fact48 fact344 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact346 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact347 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic230 _ _ Shared03.fact325 Shared03.fact325 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact348 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic50 _ _ _ Shared03.fact24 fact347 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact349 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact350 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic96 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h678 : (((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ ⊕ ℝ
      let Y : Type _ := ℝ ⊕ ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)))
    have h677 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic231 (CompactSpace (ℝ ⊕ ℝ)) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) Shared03.fact348 Shared03.fact348 Shared03.fact322 Shared03.fact322 h678
    exact h677
private theorem fact352 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic228 _ _ Shared03.fact322 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h681 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))
    have h676 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic232 (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared03.fact46 fact351 Shared03.fact3 fact352 h681
    exact h676
private theorem fact354 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact331 Shared03.fact331 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact355 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic63 _ _ _ Shared03.fact35 fact354 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact356 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact330 Shared03.fact330 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact357 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact30 fact356 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact358 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact333 Shared03.fact333 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact359 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact36 fact358 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact360 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact328 Shared03.fact328 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact361 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact25 fact360 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact362 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact371 Shared03.fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact363 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact56 fact362 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact364 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact324 Shared03.fact324 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact365 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact6 fact364 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact366 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic227 _ _ Shared03.fact358 Shared03.fact358 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact367 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic63 _ _ _ Shared03.fact19 fact366 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition368 : Nonempty (ℕ → Bool) := by
  have h711 : Nonempty (ℕ → Bool) := inferInstance
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition369 : Nonempty Bool := by
  have h714 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h714
  have h713 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h714
    exact (inferInstance))
  exact h713
private theorem fact370 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h712 : Nonempty (ℕ → Bool) := condition368
  have _h715 : Nonempty Bool := condition369
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact371 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h718 : Nonempty (ℕ → Bool) := condition368
  have _h719 : Nonempty Bool := condition369
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact373 : T1Space ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact232 Shared03.fact181 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact374 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic110 _ _ _ Shared01.fact40 Shared03.fact165 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact375 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic113 _ _ _ fact373 fact374 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact376 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact280 Shared03.fact183 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact377 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact278 Shared03.fact173 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact378 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared01.fact67 Shared03.fact184 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact379 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact230 Shared03.fact186 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared03.fact272 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact381 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared03.fact234 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact382 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared01.fact53 Shared03.fact174 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact383 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact251 Shared03.fact162 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact384 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact385 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact386 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared03.fact265 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h752 : Nonempty (ℕ → Bool) := condition368
  have _h753 : Nonempty Bool := condition369
  propLogic139 _ _ _ Shared03.fact259 Shared03.fact169 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact388 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact389 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact390 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic96 _ _ _ Shared03.fact270 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h762 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h761 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic158 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact229 Shared03.fact146 Shared03.fact226 Shared03.fact167 h762
    exact h761
private theorem fact392 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact238 Shared03.fact155 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact393 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact469 Shared03.fact157 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact394 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact470 Shared03.fact158 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact395 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact239 Shared03.fact156 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared03.fact501 Shared03.fact185 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic6 _ _ Shared03.fact150 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact398 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic7 _ _ fact397 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
private theorem fact399 : Subsingleton Empty := inferInstance
private theorem fact400 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact401 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact402 : TopologyByExample.ArcConnectedSpace Empty :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (Empty)))
private theorem fact403 : TopologyByExample.PathPreconnectedSpace Empty :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Empty)))
private theorem fact404 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact405 : LocallyConnectedSpace Empty :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Empty)))
private theorem fact406 : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
private theorem fact407 : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
private theorem fact408 : TopologyByExample.TotallyPathDisconnectedSpace Empty :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Empty)))
private theorem fact409 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact410 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact411 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact412 : TotallyDisconnectedSpace Empty :=
  propLogic233 _ _ _ _ fact409 fact410 fact411 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem fact413 : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
private theorem fact414 : ZeroDimensionalSpace Empty :=
  propLogic40 _ _ _ fact409 fact413 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (Empty)))
private theorem fact415 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact416 : T0Space Empty :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact417 : TotallySeparatedSpace Empty :=
  propLogic25 _ _ _ fact414 fact416 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Empty)))
private theorem fact418 : DiscreteTopology Empty :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact419 : TopologyByExample.ScatteredSpace Empty :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Empty)))
private theorem fact420 : TopologyByExample.HasCountableDispersionSet Empty :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Empty)))
private theorem fact421 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact422 : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem fact423 : Finite Empty :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact424 : CompactSpace Empty :=
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact425 : LocallyCompactSpace Empty :=
  propLogic25 _ _ _ fact405 fact409 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (Empty)))
private theorem fact426 : SigmaCompactSpace Empty :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Empty)))
private theorem fact427 : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ
private theorem fact428 : ¬(TopologyByExample.HasIsolatedPoint Empty) :=
  propLogic6 _ _ fact427 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Empty)))
private theorem fact429 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact430 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h816 : (DiscreteTopology Empty) → (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) := by
      clear * -
      let X : Type _ := Empty
      intro h1
      let : DiscreteTopology Empty := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have h815 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := propLogic0 (DiscreteTopology Empty) (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) fact418 h816
    exact h815
private theorem fact432 : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact433 : TopologyByExample.FiniteDimensionalSpace Empty :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Empty)))
private theorem fact434 : TopologyByExample.CountableDimensionalSpace Empty :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Empty)))
private theorem fact435 : IndiscreteTopology Empty :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Empty)))
private theorem fact436 : TopologyByExample.UltraconnectedSpace Empty :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (Empty)))
private theorem fact437 : NormalSpace Empty :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (Empty)))
private theorem fact438 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty :=
  propLogic17 _ _ _ fact437 fact433 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Empty)))
private theorem fact439 : TopologicalSpace.IsCompletelyMetrizableSpace Empty :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Empty)))
private theorem fact440 : SecondCountableTopology Empty :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Empty)))
private theorem fact441 : TopologicalSpace.SeparableSpace Empty :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty ℕ := by
  have h842 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h842
  have h841 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h842
    exact (inferInstance))
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition443 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h840 : Nonempty (ℕ → Bool) := condition368
  let : Nonempty (ℕ → Bool) := h840
  have h843 : Nonempty ℕ := condition442
  let : Nonempty ℕ := h843
  have h839 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h839
private theorem fact444 : ¬(PreconnectedSpace (sp4)) :=
  have _h838 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h844 : Nonempty ((ℕ → Bool) × (ℕ)) := condition443
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact445 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h847 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h848 : Nonempty ((ℕ → Bool) × (ℕ)) := condition443
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact446 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic66 _ _ _ Shared03.fact260 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact447 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact448 : T1Space (sp4) :=
  propLogic63 _ _ _ Shared03.fact203 Shared03.fact248 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact449 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact212 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact450 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic24 _ _ _ fact448 fact449 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact451 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact452 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact454 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact215 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact455 : ¬(DiscreteTopology (sp4)) :=
  propLogic55 _ _ _ fact297 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact456 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact457 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic63 _ _ _ fact298 Shared03.fact252 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact458 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact459 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact444 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact460 : ¬(CompactSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact194 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact461 : LocallyCompactSpace (sp4) :=
  propLogic63 _ _ _ Shared03.fact208 Shared03.fact258 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact462 : SigmaCompactSpace (sp4) :=
  propLogic63 _ _ _ Shared03.fact210 Shared03.fact277 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact463 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact464 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic68 _ _ _ Shared03.fact206 Shared03.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact465 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h889 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h890 : Nonempty ((ℕ → Bool) × (ℕ)) := condition443
  propLogic234 _ _ _ Shared03.fact209 Shared03.fact260 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact466 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact465 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact467 : SecondCountableTopology (sp4) :=
  propLogic63 _ _ _ Shared03.fact216 Shared03.fact247 («conditional_rule.sum-second-countable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact468 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic15 _ _ _ Shared03.fact197 fact301 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact469 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic55 _ _ _ fact468 («conditional_rule.sum-open-orbits» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact470 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic113 _ _ _ fact467 fact469 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact471 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact466 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact472 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact214 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h907 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)))
    have h906 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic232 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact305 Shared03.fact254 Shared03.fact194 Shared03.fact223 h907
    exact h906
private theorem fact474 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic63 _ _ _ Shared03.fact198 Shared03.fact249 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact475 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic63 _ _ _ fact306 Shared03.fact245 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact476 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic63 _ _ _ fact307 Shared03.fact250 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact477 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic63 _ _ _ Shared03.fact199 Shared03.fact241 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact478 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic63 _ _ _ fact309 Shared03.fact282 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact479 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic63 _ _ _ Shared03.fact195 Shared03.fact225 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact480 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic63 _ _ _ Shared03.fact217 Shared03.fact275 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact481 : ¬(PreconnectedSpace (sp5)) :=
  have _h923 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h924 : Nonempty (ℕ → ℕ) := condition310
  propLogic102 _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact482 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h927 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h928 : Nonempty (ℕ → ℕ) := condition310
  propLogic102 _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact483 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact48 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact484 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact485 : T1Space (sp5) :=
  propLogic75 _ _ _ Shared03.fact203 Shared03.fact34 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact486 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact212 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact487 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic24 _ _ _ fact485 fact486 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact488 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact489 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact219 («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact490 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact491 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact52 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact492 : ¬(DiscreteTopology (sp5)) :=
  propLogic74 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact493 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact494 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic75 _ _ _ fact298 Shared03.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact495 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact482 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact496 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact481 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact497 : ¬(CompactSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact498 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact47 («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact499 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic74 _ _ _ Shared03.fact53 («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact500 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact501 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic103 _ _ _ Shared03.fact206 Shared03.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact502 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h969 : Nonempty (Set.Ico (0 : ℝ) 1) := condition299
  have _h970 : Nonempty (ℕ → ℕ) := condition310
  propLogic222 _ _ _ Shared03.fact209 Shared03.fact48 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact503 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact504 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic194 _ _ _ _ _ _ _ _ _ _ Shared03.fact217 Shared03.fact19 Shared03.fact208 Shared03.fact22 fact303 («conditional_rule.sum-lc-nlc-symmetry» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact505 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact503 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact506 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic119 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h981 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := ℕ → ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h980 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic235 (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) fact305 Shared03.fact46 Shared03.fact194 Shared03.fact3 h981
    exact h980
private theorem fact508 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic75 _ _ _ Shared03.fact198 Shared03.fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact509 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic75 _ _ _ fact306 Shared03.fact30 («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact510 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic75 _ _ _ fact307 Shared03.fact36 («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact511 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact199 Shared03.fact25 («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact512 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic75 _ _ _ fact309 Shared03.fact56 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact513 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact195 Shared03.fact6 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact514 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic75 _ _ _ Shared03.fact217 Shared03.fact19 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨fact3, fact4, fact8, fact11, fact12, fact14, fact16, fact18, fact22, fact24, fact26, fact28, fact35, fact36, fact38, fact39, fact40, fact41, fact45, fact46, fact48, fact49, fact55, fact56, fact58, fact60, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact3) (dec_true fact4) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact53, fact67⟩, realises2⟩
-- 1000000000000001110011010000000: countable-power(dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (PreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (CompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (LocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact69, fact71, fact73, fact80, fact83, fact79, fact84, fact86, fact89, fact92, fact93, fact94, fact82, fact95, fact98, fact100, fact104, fact105, fact111, fact113, fact116, fact117, fact121, fact110, fact122, fact123, fact124, fact128, fact127, fact133, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (ℕ → (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  Core.mk_realises 11763713 (dec_true fact69) (dec_false fact71) (dec_false fact73) (dec_false fact80) (dec_false fact83) (dec_false fact79) (dec_false fact84) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact82) (dec_false fact95) (dec_false fact98) (dec_true fact100) (dec_true fact104) (dec_true fact105) (dec_false fact111) (dec_false fact113) (dec_true fact116) (dec_true fact117) (dec_false fact121) (dec_true fact110) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact128) (dec_false fact127) (dec_false fact133) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨fact108, fact120⟩, realises47⟩
-- 0010000000000000010000000000011: sum(disjoint-cubes, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact136, fact137, fact138, fact139, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact140, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact160, fact161, fact162, fact164, fact163, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  Core.mk_realises 1610743812 (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact140) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact164) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact169, fact170⟩, realises60⟩
-- 0010000000000000010100000000011: sum(sum(disjoint-cubes, finite-discrete), rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact172, fact173, fact174, fact175, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact176, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact196, fact197, fact198, fact200, fact199, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  Core.mk_realises 1611268100 (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact176) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_false fact199) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_true fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact205, fact206⟩, realises66⟩
-- 1100000000001001110000000001111: extended-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (CompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) := ⟨fact2, fact1, fact5, fact207, fact208, fact13, fact15, fact17, fact21, fact23, fact25, fact27, fact209, fact9, fact37, fact42, fact212, fact43, fact44, fact34, fact213, fact214, fact215, fact216, fact57, fact59, fact217, fact218, fact219, fact220, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (TopologyByExample.ExtendedTopologistsSineCurve) = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  Core.mk_realises 2013499395 (dec_true fact2) (dec_true fact1) (dec_false fact5) (dec_false fact207) (dec_false fact208) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_true fact209) (dec_false fact9) (dec_false fact37) (dec_true fact42) (dec_true fact212) (dec_true fact43) (dec_false fact44) (dec_false fact34) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact57) (dec_false fact59) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_true fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ExtendedTopologistsSineCurve), inferInstance, ⟨fact29, fact66⟩, realises118⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact224, fact223, fact227, fact230, fact231, fact232, fact233, fact234, fact238, fact239, fact229, fact240, fact241, fact242, fact243, fact235, fact246, fact247, fact252, fact254, fact255, fact256, fact260, fact261, fact262, fact228, fact263, fact264, fact265, fact266, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact224) (dec_true fact223) (dec_true fact227) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact238) (dec_false fact239) (dec_false fact229) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_true fact235) (dec_true fact246) (dec_true fact247) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact228) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_true fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact269, fact270⟩, realises120⟩
-- 1000000000000001110011010001111: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) := ⟨fact68, fact70, fact72, fact90, fact271, fact78, fact81, fact85, fact88, fact274, fact275, fact276, fact272, fact277, fact97, fact99, fact103, fact278, fact281, fact282, fact115, fact114, fact283, fact96, fact286, fact287, fact288, fact289, fact290, fact291, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  Core.mk_realises 2025029633 (dec_true fact68) (dec_false fact70) (dec_false fact72) (dec_false fact90) (dec_false fact271) (dec_false fact78) (dec_false fact81) (dec_false fact85) (dec_false fact88) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact272) (dec_false fact277) (dec_false fact97) (dec_true fact99) (dec_true fact103) (dec_true fact278) (dec_false fact281) (dec_false fact282) (dec_true fact115) (dec_true fact114) (dec_false fact283) (dec_true fact96) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, ⟨fact107, fact119⟩, realises150⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared03.fact197, Shared03.fact196, Shared03.fact209, fact294, fact295, Shared03.fact212, Shared03.fact218, Shared03.fact219, Shared03.fact220, Shared03.fact215, fact297, Shared03.fact213, fact298, fact300, Shared03.fact201, Shared03.fact194, Shared03.fact208, Shared03.fact210, Shared03.fact211, Shared03.fact206, fact301, fact302, fact303, fact304, Shared03.fact214, fact305, Shared03.fact198, fact306, fact307, Shared03.fact199, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared03.fact197) (dec_true Shared03.fact196) (dec_true Shared03.fact209) (dec_false fact294) (dec_false fact295) (dec_false Shared03.fact212) (dec_false Shared03.fact218) (dec_false Shared03.fact219) (dec_false Shared03.fact220) (dec_false Shared03.fact215) (dec_false fact297) (dec_false Shared03.fact213) (dec_true fact298) (dec_true fact300) (dec_false Shared03.fact201) (dec_false Shared03.fact194) (dec_true Shared03.fact208) (dec_true Shared03.fact210) (dec_false Shared03.fact211) (dec_false Shared03.fact206) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false Shared03.fact214) (dec_true fact305) (dec_true Shared03.fact198) (dec_true fact306) (dec_true fact307) (dec_true Shared03.fact199) (dec_true fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared03.fact195, Shared03.fact217⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact314, fact315, fact316, fact317, fact322, fact321, fact324, fact326, fact328, fact329, fact330, fact332, fact334, fact335, fact336, fact337, fact338, fact339, fact341, fact343, fact345, fact346, fact348, fact349, fact350, fact353, fact355, fact357, fact359, fact361, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact322) (dec_false fact321) (dec_false fact324) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact346) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_true fact353) (dec_true fact355) (dec_true fact357) (dec_true fact359) (dec_true fact361) (dec_true fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact365, fact367⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact370, fact371, Shared02.fact370, fact372, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, Shared02.fact337, Shared02.fact367, Shared02.fact376, fact386, Shared02.fact363, fact387, fact388, Shared02.fact360, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact370) (dec_false fact371) (dec_false Shared02.fact370) (dec_false fact372) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_true Shared02.fact337) (dec_true Shared02.fact367) (dec_true Shared02.fact376) (dec_false fact386) (dec_true Shared02.fact363) (dec_false fact387) (dec_false fact388) (dec_true Shared02.fact360) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared02.fact341, Shared02.fact373⟩, realises181⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact150, Shared03.fact151, Shared03.fact169, fact397, fact398, Shared03.fact183, Shared03.fact173, Shared03.fact184, Shared03.fact186, Shared03.fact163, Shared03.fact147, Shared03.fact174, Shared03.fact162, Shared03.fact152, Shared03.fact159, Shared03.fact146, Shared03.fact168, Shared03.fact179, Shared03.fact172, Shared03.fact164, Shared03.fact166, Shared03.fact145, Shared03.fact154, Shared03.fact142, Shared03.fact176, Shared03.fact167, Shared03.fact155, Shared03.fact157, Shared03.fact158, Shared03.fact156, Shared03.fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact150) (dec_false Shared03.fact151) (dec_true Shared03.fact169) (dec_false fact397) (dec_false fact398) (dec_true Shared03.fact183) (dec_true Shared03.fact173) (dec_true Shared03.fact184) (dec_true Shared03.fact186) (dec_true Shared03.fact163) (dec_true Shared03.fact147) (dec_true Shared03.fact174) (dec_true Shared03.fact162) (dec_false Shared03.fact152) (dec_false Shared03.fact159) (dec_true Shared03.fact146) (dec_true Shared03.fact168) (dec_true Shared03.fact179) (dec_false Shared03.fact172) (dec_true Shared03.fact164) (dec_true Shared03.fact166) (dec_true Shared03.fact145) (dec_true Shared03.fact154) (dec_true Shared03.fact142) (dec_false Shared03.fact176) (dec_true Shared03.fact167) (dec_true Shared03.fact155) (dec_true Shared03.fact157) (dec_true Shared03.fact158) (dec_true Shared03.fact156) (dec_true Shared03.fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact148, Shared03.fact178⟩, realises188⟩
-- 1111011111111001111011101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (PreconnectedSpace Empty) ∧ (TopologyByExample.PathPreconnectedSpace Empty) ∧ (LocallyConnectedSpace Empty) ∧ (TopologyByExample.BiconnectedSpace Empty) ∧ (¬(TopologyByExample.HasDispersionPoint Empty)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Empty) ∧ (TotallyDisconnectedSpace Empty) ∧ (TotallySeparatedSpace Empty) ∧ (ZeroDimensionalSpace Empty) ∧ (TopologyByExample.ScatteredSpace Empty) ∧ (DiscreteTopology Empty) ∧ (TopologyByExample.PunctiformSpace Empty) ∧ (TopologyByExample.HasCountableDispersionSet Empty) ∧ (¬(ContractibleSpace Empty)) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (CompactSpace Empty) ∧ (LocallyCompactSpace Empty) ∧ (SigmaCompactSpace Empty) ∧ (TopologyByExample.NowhereLocallyCompactSpace Empty) ∧ (¬(TopologyByExample.HasIsolatedPoint Empty)) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.RigidSpace Empty) ∧ (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.FiniteDimensionalSpace Empty) ∧ (TopologyByExample.CountableDimensionalSpace Empty) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := ⟨fact401, fact403, fact405, fact400, fact406, fact408, fact412, fact417, fact414, fact419, fact418, fact407, fact420, fact421, fact422, fact424, fact425, fact426, fact413, fact428, fact410, fact429, fact430, fact411, fact415, fact431, fact409, fact432, fact433, fact434, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (Empty) = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  Core.mk_realises 2138546159 (dec_true fact401) (dec_true fact403) (dec_true fact405) (dec_true fact400) (dec_false fact406) (dec_true fact408) (dec_true fact412) (dec_true fact417) (dec_true fact414) (dec_true fact419) (dec_true fact418) (dec_true fact407) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact413) (dec_false fact428) (dec_true fact410) (dec_true fact429) (dec_true fact430) (dec_false fact411) (dec_true fact415) (dec_true fact431) (dec_true fact409) (dec_true fact432) (dec_true fact433) (dec_true fact434) (dec_true fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, ⟨fact439, fact441⟩, realises189⟩
-- 0000000000001000110000000111111: sum(half-open-interval, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact444, fact445, fact446, fact447, fact450, fact449, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  Core.mk_realises 2114129920 (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact450) (dec_false fact449) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact479, fact480⟩, realises224⟩
-- 0000000000001000000000000111111: sum(half-open-interval, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) := ⟨fact481, fact482, fact483, fact484, fact487, fact486, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  Core.mk_realises 2113933312 (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact487) (dec_false fact486) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_true fact509) (dec_true fact510) (dec_true fact511) (dec_true fact512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact513, fact514⟩, realises225⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
