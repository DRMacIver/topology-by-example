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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
import TopologyByExample.Theorems.HasClosedPoint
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic3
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp1 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp2 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp3 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)
private noncomputable abbrev sp4 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp5 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)
private noncomputable abbrev sp6 := (TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp7 := (TopologyByExample.SineInsertionConstruction.Space) × (ℕ)
private noncomputable abbrev sp8 := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)
private noncomputable abbrev sp9 := TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)
private theorem fact0 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact1 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact0 Shared03.fact249 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.BucketHandle.Space := by
  have h4 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.RigidRealPower := by
  have h6 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h6
private theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h5 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h7 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact7 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h11 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact9 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  have _h14 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h15 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic120 _ _ _ fact8 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic120 _ _ _ fact10 («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h22 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h23 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h28 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h29 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact14 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h34 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h35 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact16 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ _ fact0 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h42 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h43 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact22 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact23 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic25 _ _ _ fact21 fact23 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h50 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h51 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic51 _ _ _ fact24 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : ¬(DiscreteTopology (sp2)) :=
  have _h56 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic84 _ _ fact26 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h61 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h62 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic120 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h65 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h66 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic120 _ _ _ fact22 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : ¬(ContractibleSpace (sp2)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic56 _ _ _ Shared03.fact265 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(CompactSpace (sp2)) :=
  have _h75 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h76 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic50 _ _ _ Shared03.fact242 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(LocallyCompactSpace (sp2)) :=
  have _h79 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h80 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic56 _ _ _ Shared03.fact266 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(SigmaCompactSpace (sp2)) :=
  have _h83 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h84 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic50 _ _ _ Shared03.fact241 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact38 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact39 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  have _h90 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact40 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic54 _ _ _ fact39 Shared03.fact268 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact42 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact43 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact44 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ _ _ fact0 fact43 fact44 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic51 _ _ _ fact45 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h105 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h106 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic50 _ _ _ Shared03.fact278 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic121 _ _ _ fact47 fact40 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact50 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact21 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact41 fact38 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact51 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact53 : BaireSpace (sp2) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic122 _ _ _ _ _ fact1 fact50 fact53 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact56 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h124 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h125 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic120 _ _ _ fact56 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h129 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h128 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact0 fact6 h129
  exact h128
private theorem fact59 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h130 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h131 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic123 _ _ _ _ _ fact37 fact58 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact60 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h134 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h135 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic124 _ _ _ fact12 Shared03.fact271 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h138 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h139 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic56 _ _ _ Shared03.fact261 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h142 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h143 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic56 _ _ _ Shared03.fact260 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h146 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h147 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic56 _ _ _ Shared03.fact256 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h150 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h151 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic56 _ _ _ Shared03.fact255 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact66 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact65 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty (ℕ → Bool) := by
  have h160 : Nonempty (ℕ → Bool) := inferInstance
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nonempty ℕ := by
  have h163 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h163
  have h162 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h163
    exact (inferInstance))
  exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h161 : Nonempty (ℕ → Bool) := condition67
  let : Nonempty (ℕ → Bool) := h161
  have h164 : Nonempty ℕ := condition68
  let : Nonempty ℕ := h164
  have h159 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h159
private theorem fact70 : ¬(PreconnectedSpace (sp6)) :=
  have _h158 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h165 : Nonempty ((ℕ → Bool) × (ℕ)) := condition69
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h168 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h169 : Nonempty ((ℕ → Bool) × (ℕ)) := condition69
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact72 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact73 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic61 _ _ _ fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact75 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact77 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact78 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic61 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ fact24 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ fact26 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic61 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact83 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact84 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact85 : ¬(CompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact86 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact87 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact86 fact38 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact88 : LocallyCompactSpace (sp6) :=
  propLogic58 _ _ _ fact87 Shared02.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact89 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact90 : SigmaCompactSpace (sp6) :=
  propLogic58 _ _ _ fact89 Shared02.fact397 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact39 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic64 _ _ _ fact45 Shared02.fact385 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h214 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h214
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h215 : Nontrivial TopologyByExample.BucketHandle.Space := condition93
  have _h216 : Nonempty ((ℕ → Bool) × (ℕ)) := condition69
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ fact0 Shared01.fact310 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact97 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic15 _ _ _ fact0 fact96 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic109 _ _ _ fact21 fact97 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact99 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h225 : Nontrivial TopologyByExample.BucketHandle.Space := condition93
  have _h226 : Nonempty ((ℕ → Bool) × (ℕ)) := condition69
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ fact65 Shared02.fact394 fact0 Shared01.fact310 fact98 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact100 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact101 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic96 _ _ _ fact56 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact102 : SecondCountableTopology (sp6) :=
  propLogic58 _ _ _ fact21 Shared02.fact391 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact103 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic61 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h237 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h232 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact102 fact104 h237
  exact h232
private theorem fact106 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact107 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic58 _ _ _ fact106 Shared01.fact279 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact108 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact109 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic58 _ _ _ fact108 Shared01.fact285 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact110 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact108 fact21 fact86 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact111 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic58 _ _ _ fact110 Shared01.fact275 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact112 : NormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic13 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact113 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic17 _ _ _ fact112 fact108 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact114 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic58 _ _ _ fact113 Shared01.fact314 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic58 _ _ _ fact51 Shared02.fact380 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact116 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic58 _ _ _ fact65 Shared02.fact394 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact117 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact118 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact120 : T0Space Bool :=
  propLogic0 _ _ Shared03.fact314 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty Bool := by
  have h268 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h268
  have h267 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h268
    exact (inferInstance))
  exact h267
private theorem fact122 : TopologyByExample.HasClosedPoint Bool :=
  have _h269 : Nonempty Bool := condition121
  propLogic13 _ _ _ Shared03.fact303 fact120 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
private theorem fact123 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic127 _ _ fact122 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
private theorem fact124 : TopologyByExample.HasClosedPoint ℕ :=
  have _h274 : Nonempty ℕ := condition68
  propLogic3 _ _ Shared02.fact30 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
private theorem fact125 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic127 _ _ fact124 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
private theorem fact126 : ¬(PreconnectedSpace (sp9)) :=
  propLogic128 _ _ _ _ _ fact123 fact125 Shared02.fact14 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  propLogic129 _ _ _ _ _ fact123 fact125 Shared02.fact16 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic129 _ _ _ _ _ fact123 fact125 Shared02.fact49 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact130 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact131 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared02.fact399 Shared02.fact61 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact132 : TotallyDisconnectedSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared01.fact309 Shared02.fact40 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact133 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic19 _ _ Shared02.fact38 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact134 : TotallySeparatedSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared00.fact108 fact133 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact135 : ZeroDimensionalSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared01.fact220 Shared02.fact21 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact136 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic129 _ _ _ _ _ fact123 fact125 Shared02.fact53 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(DiscreteTopology (sp9)) :=
  propLogic128 _ _ _ _ _ fact123 fact125 Shared02.fact28 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact138 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared00.fact85 Shared02.fact51 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact139 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared03.fact361 Shared02.fact41 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(ContractibleSpace (sp9)) :=
  propLogic131 _ _ _ _ _ fact123 fact125 Shared02.fact17 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic128 _ _ _ _ _ fact123 fact125 Shared02.fact35 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(CompactSpace (sp9)) :=
  propLogic128 _ _ _ _ _ fact123 fact125 Shared02.fact5 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact143 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic103 _ _ Shared02.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact144 : ¬(WeaklyLocallyCompactSpace (sp9)) :=
  propLogic129 _ _ _ _ _ fact123 fact125 fact143 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp9)))
private theorem fact146 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic129 _ _ _ _ _ fact123 fact125 Shared02.fact57 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic132 _ _ _ _ _ _ fact123 fact125 Shared01.fact330 Shared03.fact320 Shared03.fact372 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic133 _ _ _ _ _ fact123 fact125 Shared03.fact372 Shared02.fact46 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic134 _ _ _ _ _ _ _ fact123 fact125 Shared01.fact330 Shared03.fact320 Shared03.fact372 Shared02.fact45 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact151 : SecondCountableTopology (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared03.fact382 Shared02.fact25 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic135 _ _ _ _ _ _ _ _ fact123 fact125 Shared01.fact330 fact151 Shared03.fact320 Shared03.fact372 Shared02.fact45 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic136 _ _ _ _ _ fact123 fact125 Shared03.fact308 Shared02.fact8 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact155 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic31 _ _ _ _ _ fact135 fact154 fact151 fact137 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp9)))
private theorem fact156 : T1Space (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared03.fact392 Shared02.fact31 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h339 : (ZeroDimensionalSpace (sp9)) → (SecondCountableTopology (sp9)) → (T1Space (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp9
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp9) := h1
      let : SecondCountableTopology (sp9) := h2
      let : T1Space (sp9) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)
    have h336 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic63 (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) (T1Space (sp9)) (ZeroDimensionalSpace (sp9)) fact135 fact151 fact156 h339
    exact h336
private theorem fact158 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic63 _ _ _ _ fact135 fact151 fact156 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp9)))
private theorem fact159 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic136 _ _ _ _ _ fact123 fact125 Shared03.fact352 Shared02.fact27 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact160 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic136 _ _ _ _ _ fact123 fact125 Shared03.fact358 Shared02.fact33 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact161 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic136 _ _ _ _ _ fact123 fact125 Shared03.fact350 Shared02.fact22 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact162 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared03.fact406 Shared02.fact62 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact163 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic130 _ _ _ _ _ fact123 fact125 Shared03.fact329 Shared02.fact56 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty (ℕ → ℕ) := by
  have h354 : Nonempty (ℕ → ℕ) := inferInstance
  exact h354
private theorem fact165 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h353 : Nonempty (ℕ → Bool) := condition67
  have _h355 : Nonempty (ℕ → ℕ) := condition164
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact166 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h358 : Nonempty (ℕ → Bool) := condition67
  have _h359 : Nonempty (ℕ → ℕ) := condition164
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact167 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact168 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact169 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact392 Shared02.fact31 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact170 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic26 _ _ Shared00.fact142 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact171 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic124 _ _ _ Shared00.fact73 fact170 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact172 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic109 _ _ _ fact169 fact171 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact173 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared02.fact399 Shared02.fact61 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact174 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared01.fact309 Shared02.fact40 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact175 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared00.fact108 fact133 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact176 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared01.fact220 Shared02.fact21 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact177 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact53 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact178 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact179 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared00.fact85 Shared02.fact51 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact180 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact361 Shared02.fact41 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact181 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact182 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact183 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact184 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact185 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact186 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ Shared01.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic54 _ _ _ Shared03.fact372 Shared02.fact46 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact188 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h404 : Nonempty (ℕ → Bool) := condition67
  have _h405 : Nonempty (ℕ → ℕ) := condition164
  propLogic137 _ _ _ _ _ Shared03.fact320 Shared02.fact48 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact189 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact190 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared03.fact311 Shared02.fact19 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact191 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact192 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact193 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact382 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h418 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h415 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic63 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact176 fact193 fact169 h418
    exact h415
private theorem fact195 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact349 Shared02.fact32 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact196 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact352 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact197 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact358 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact198 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact350 Shared02.fact22 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact406 Shared02.fact62 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact308 Shared02.fact8 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact201 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic48 _ _ _ Shared03.fact329 Shared02.fact56 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact202 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h434 : Nonempty (ℕ → ℕ) := condition164
  have _h435 : Nonempty Bool := condition121
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h438 : Nonempty (ℕ → ℕ) := condition164
  have _h439 : Nonempty Bool := condition121
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact204 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact206 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact31 Shared03.fact391 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic99 _ _ _ fact170 Shared02.fact189 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic109 _ _ _ fact206 fact207 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact209 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact61 Shared02.fact209 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact210 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact40 Shared02.fact199 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact211 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ fact133 Shared02.fact210 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact212 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact21 Shared02.fact212 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact53 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact214 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact215 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact51 Shared02.fact200 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact216 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact41 Shared02.fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact217 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact218 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact219 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact220 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact221 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic57 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact223 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic62 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h482 : Nonempty (ℕ → ℕ) := condition164
  have _h483 : Nonempty Bool := condition121
  propLogic138 _ _ _ Shared02.fact49 Shared02.fact193 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact226 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact19 Shared03.fact312 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact228 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic96 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact229 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact25 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h496 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h493 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic63 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact212 fact229 fact206 h496
    exact h493
private theorem fact231 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact32 Shared03.fact326 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact232 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact27 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact33 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact234 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact22 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact235 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact62 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact236 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact8 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact237 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic58 _ _ _ Shared02.fact56 Shared03.fact328 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact238 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared00.fact143 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact239 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact240 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h516 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h516
private theorem fact242 : ¬(PreconnectedSpace (sp4)) :=
  have _h517 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h518 : Nonempty (ℕ → ℕ) := condition164
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h521 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h522 : Nonempty (ℕ → ℕ) := condition164
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact244 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact245 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact247 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact15 Shared02.fact61 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact248 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact252 : ¬(DiscreteTopology (sp4)) :=
  propLogic51 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact254 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic48 _ _ _ Shared00.fact17 Shared02.fact41 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact256 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact257 : ¬(CompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact258 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact259 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic50 _ _ _ Shared02.fact57 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact260 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic51 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic54 _ _ _ Shared00.fact24 Shared02.fact46 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h561 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h561
private theorem fact263 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h562 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h563 : Nonempty (ℕ → ℕ) := condition164
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact40 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact264 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact265 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h568 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h569 : Nonempty (ℕ → ℕ) := condition164
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact56 Shared00.fact8 Shared02.fact40 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact267 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic56 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact268 : SecondCountableTopology (sp4) :=
  propLogic48 _ _ _ Shared00.fact9 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact269 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic51 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h580 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h575 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact268 fact269 h580
  exact h575
private theorem fact271 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact18 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact272 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact19 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact273 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact20 Shared02.fact22 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact274 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact36 Shared02.fact62 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact7 Shared02.fact8 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact276 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic48 _ _ _ Shared00.fact10 Shared02.fact56 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact277 : ¬(PreconnectedSpace (sp3)) :=
  have _h594 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h595 : Nonempty (ℕ → Bool) := condition67
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h598 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h599 : Nonempty (ℕ → Bool) := condition67
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact279 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact280 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact281 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact282 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact15 Shared02.fact399 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact283 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact284 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact286 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact287 : ¬(DiscreteTopology (sp3)) :=
  propLogic51 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact288 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact289 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic48 _ _ _ Shared00.fact17 Shared03.fact361 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact290 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact291 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact292 : CompactSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact0 Shared03.fact304 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact293 : LocallyCompactSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact11 Shared03.fact320 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact294 : SigmaCompactSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact14 Shared03.fact331 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic51 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact296 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic54 _ _ _ Shared00.fact24 Shared03.fact372 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact297 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h638 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h639 : Nonempty (ℕ → Bool) := condition67
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared01.fact309 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact298 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h644 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h645 : Nonempty (ℕ → Bool) := condition67
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared03.fact329 Shared00.fact8 Shared01.fact309 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact300 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact301 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic56 _ _ _ Shared01.fact300 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact302 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared00.fact0 Shared03.fact304 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact303 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic51 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact304 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact18 Shared03.fact352 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact305 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact19 Shared03.fact358 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact306 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact20 Shared03.fact350 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact307 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact36 Shared03.fact406 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact7 Shared03.fact308 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact309 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic48 _ _ _ Shared00.fact10 Shared03.fact329 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact310 : ¬(PreconnectedSpace (sp7)) :=
  have _h668 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h669 : Nonempty ℕ := condition68
  propLogic50 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact311 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic109 _ _ _ Shared00.fact15 Shared00.fact23 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact312 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h674 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h675 : Nonempty ℕ := condition68
  propLogic51 _ _ _ fact311 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact313 : ¬(LocallyConnectedSpace (sp7)) :=
  have _h678 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h679 : Nonempty ℕ := condition68
  propLogic51 _ _ _ Shared00.fact12 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact314 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  have _h682 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h683 : Nonempty ℕ := condition68
  propLogic120 _ _ _ Shared00.fact5 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact315 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ Shared00.fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact316 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic120 _ _ _ fact315 («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact317 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact15 Shared02.fact60 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact318 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h692 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h693 : Nonempty ℕ := condition68
  propLogic51 _ _ _ Shared00.fact26 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact319 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h696 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h697 : Nonempty ℕ := condition68
  propLogic51 _ _ _ Shared00.fact35 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h700 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h701 : Nonempty ℕ := condition68
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h704 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h705 : Nonempty ℕ := condition68
  propLogic51 _ _ _ Shared00.fact34 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact322 : ¬(DiscreteTopology (sp7)) :=
  have _h708 : Nonempty ℕ := condition68
  propLogic84 _ _ Shared00.fact21 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact323 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h711 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h712 : Nonempty ℕ := condition68
  propLogic120 _ _ _ Shared00.fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact324 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  have _h715 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h716 : Nonempty ℕ := condition68
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared02.fact54 Shared02.fact39 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact325 : ¬(ContractibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact326 : ¬(ContractibleSpace (sp7)) :=
  propLogic51 _ _ _ fact325 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic56 _ _ _ Shared02.fact34 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact328 : ¬(CompactSpace (sp7)) :=
  have _h725 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h726 : Nonempty ℕ := condition68
  propLogic50 _ _ _ Shared02.fact4 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact329 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact11 Shared02.fact344 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact330 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact14 Shared02.fact364 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic54 _ _ _ Shared00.fact32 Shared02.fact354 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic51 _ _ _ Shared00.fact24 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h737 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h738 : Nonempty ℕ := condition68
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared00.fact28 Shared02.fact39 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h743 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h744 : Nonempty ℕ := condition68
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared00.fact9 Shared00.fact28 Shared02.fact39 Shared02.fact55 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact337 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h749 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h750 : Nonempty ℕ := condition68
  propLogic56 _ _ _ Shared01.fact140 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact338 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h753 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h754 : Nonempty ℕ := condition68
  propLogic123 _ _ _ _ _ Shared00.fact0 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact339 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h757 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h758 : Nonempty ℕ := condition68
  propLogic120 _ _ _ Shared00.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact340 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact3 Shared00.fact157 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact341 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared00.fact16 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact342 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic4 _ _ _ _ _ fact330 fact340 fact341 fact324 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact343 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact344 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact345 : SecondCountableTopology (sp7) :=
  propLogic1 _ _ _ Shared00.fact9 Shared02.fact24 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact346 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ Shared00.fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact347 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact348 : CompletelyNormalSpace (sp7) :=
  have _h778 : Nonempty ℕ := condition68
  propLogic92 _ _ _ Shared02.fact3 fact347 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic33 _ _ _ _ fact345 fact348 fact344 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact7 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact351 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact10 Shared02.fact55 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact352 : ¬(PreconnectedSpace (sp8)) :=
  have _h786 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h787 : Nonempty ℕ := condition68
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h790 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h791 : Nonempty ℕ := condition68
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact354 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact355 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact356 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact355 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact357 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact15 Shared02.fact60 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact358 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact359 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact362 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact363 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact364 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic48 _ _ _ Shared00.fact17 Shared02.fact328 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact365 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact366 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact367 : ¬(CompactSpace (sp8)) :=
  propLogic50 _ _ _ Shared02.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact368 : LocallyCompactSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact11 Shared02.fact344 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact369 : SigmaCompactSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact14 Shared02.fact364 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact371 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic110 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact372 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h830 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h831 : Nonempty ℕ := condition68
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact373 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact374 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h836 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h837 : Nonempty ℕ := condition68
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact55 Shared00.fact8 Shared02.fact39 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact375 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact376 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic56 _ _ _ Shared01.fact140 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact377 : SecondCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared00.fact9 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact378 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic51 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h848 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h843 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact377 fact378 h848
  exact h843
private theorem fact380 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact18 Shared02.fact319 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact381 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact19 Shared02.fact325 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact382 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact20 Shared02.fact315 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact36 Shared02.fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact7 Shared02.fact7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact385 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic48 _ _ _ Shared00.fact10 Shared02.fact55 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact386 : ¬(PreconnectedSpace (sp5)) :=
  have _h862 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h863 : Nonempty Bool := condition121
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h866 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h867 : Nonempty Bool := condition121
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact388 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact390 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact389 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact391 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact15 Shared02.fact209 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact392 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact393 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact396 : ¬(DiscreteTopology (sp5)) :=
  propLogic61 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact398 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic58 _ _ _ Shared00.fact17 Shared02.fact185 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact399 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact401 : CompactSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact0 Shared03.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact402 : LocallyCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact11 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact403 : SigmaCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact14 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic61 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact405 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic62 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact406 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h906 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h907 : Nonempty Bool := condition121
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact199 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact407 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact408 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h912 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h913 : Nonempty Bool := condition121
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared03.fact328 Shared00.fact8 Shared02.fact199 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic97 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact411 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic144 _ _ _ _ _ Shared00.fact0 Shared03.fact303 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact412 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact413 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact18 Shared02.fact181 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact414 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact19 Shared02.fact182 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact415 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact20 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact416 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact36 Shared02.fact211 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact7 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact418 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact10 Shared03.fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty TopologyByExample.MetricFan := by
  have h937 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h937
private theorem fact420 : ¬(PreconnectedSpace (sp0)) :=
  have _h936 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h938 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic57 _ _ _ Shared02.fact226 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact421 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h941 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h942 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ fact311 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact422 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h945 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h946 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact423 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  have _h949 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h950 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic96 _ _ _ Shared00.fact5 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact424 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic96 _ _ _ fact315 («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact425 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact15 Shared02.fact254 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact426 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h957 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h958 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h961 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h962 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h965 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h966 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact429 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h969 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h970 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic61 _ _ _ Shared00.fact34 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact430 : ¬(DiscreteTopology (sp0)) :=
  have _h973 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic84 _ _ Shared00.fact21 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact431 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h976 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h977 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic96 _ _ _ Shared00.fact27 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  have _h980 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h981 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared02.fact216 Shared02.fact247 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : ¬(ContractibleSpace (sp0)) :=
  propLogic61 _ _ _ fact325 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact434 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic97 _ _ _ Shared02.fact239 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact435 : ¬(CompactSpace (sp0)) :=
  have _h988 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h989 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic57 _ _ _ Shared02.fact219 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : ¬(LocallyCompactSpace (sp0)) :=
  have _h992 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h993 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic97 _ _ _ Shared02.fact213 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : SigmaCompactSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact14 Shared02.fact252 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact32 Shared02.fact245 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact439 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic61 _ _ _ Shared00.fact24 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact440 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1002 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1003 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared00.fact28 Shared02.fact247 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact441 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact442 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1008 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1009 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic146 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared00.fact9 Shared00.fact28 Shared02.fact247 Shared02.fact251 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact444 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h1014 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1015 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic97 _ _ _ Shared02.fact250 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h1018 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1019 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic147 _ _ _ _ _ Shared00.fact0 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h1022 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1023 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic96 _ _ _ Shared00.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact447 : RegularSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact3 Shared02.fact249 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact448 : T1Space (sp0) :=
  propLogic60 _ _ _ Shared00.fact16 Shared02.fact236 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact449 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic4 _ _ _ _ _ fact437 fact447 fact448 fact432 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact450 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp0)))
private theorem fact451 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact20 Shared02.fact227 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact452 : NormalSpace (sp0) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact0 Shared00.fact3 Shared00.fact9 Shared02.fact230 Shared02.fact229 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact453 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic17 _ _ _ fact452 fact450 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp0)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact7 Shared02.fact222 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic60 _ _ _ Shared00.fact10 Shared02.fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : ¬(PreconnectedSpace (sp1)) :=
  have _h1044 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1045 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact457 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1048 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition241
  have _h1049 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact458 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact12 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact461 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact15 Shared02.fact254 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact462 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact26 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact466 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared00.fact21 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact467 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact27 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact468 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic58 _ _ _ Shared00.fact17 Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact469 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact470 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact471 : ¬(CompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact219 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact472 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact213 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact473 : SigmaCompactSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact14 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact474 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact475 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic62 _ _ _ Shared02.fact241 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact476 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1088 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition262
  have _h1089 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact8 Shared02.fact247 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact477 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact476 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact478 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic148 _ _ _ _ _ _ _ Shared00.fact9 Shared02.fact234 Shared02.fact220 Shared02.fact232 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact479 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact480 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact250 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact481 : SecondCountableTopology (sp1) :=
  propLogic58 _ _ _ Shared00.fact9 Shared02.fact234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact482 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ Shared00.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1104 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1099 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact481 fact482 h1104
  exact h1099
private theorem fact484 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact18 Shared02.fact231 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact485 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact19 Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact486 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact20 Shared02.fact227 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact487 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact36 Shared02.fact256 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact488 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact7 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact489 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic58 _ _ _ Shared00.fact10 Shared02.fact251 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact1, fact5, fact7, fact9, fact11, fact13, fact15, fact17, fact20, fact25, fact27, fact29, fact30, fact32, fact33, fact34, fact35, fact36, fact40, fact46, fact48, fact49, fact54, fact55, fact57, fact59, fact60, fact61, fact62, fact63, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact1) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact20) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact40) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact52, fact66⟩, realises1⟩
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact74, fact83, fact84, fact85, fact88, fact90, fact91, fact92, fact94, fact95, fact99, fact100, fact101, fact105, fact104, fact107, fact109, fact111, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact74) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact88) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact105) (dec_false fact104) (dec_true fact107) (dec_true fact109) (dec_true fact111) (dec_true fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact115, fact116⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact0, fact2, fact6, fact8, fact10, fact12, fact14, fact16, fact19, fact24, fact26, fact28, fact22, fact31, fact117, fact37, fact87, fact89, fact39, fact45, fact96, fact118, fact98, fact119, fact56, fact58, fact103, fact106, fact108, fact110, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact0) (dec_false fact2) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact22) (dec_false fact31) (dec_true fact117) (dec_true fact37) (dec_true fact87) (dec_true fact89) (dec_false fact39) (dec_false fact45) (dec_false fact96) (dec_false fact118) (dec_false fact98) (dec_false fact119) (dec_false fact56) (dec_false fact58) (dec_false fact103) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_true fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact51, fact65⟩, realises121⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact145, fact146, fact147, fact148, fact149, fact150, fact152, fact153, fact155, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_true fact161) (dec_true fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact154, fact163⟩, realises159⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact165, fact166, fact167, fact168, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact200, fact201⟩, realises177⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact202, fact203, fact204, fact205, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact236, fact237⟩, realises179⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared02.fact14, Shared02.fact16, Shared02.fact49, Shared02.fact2, Shared02.fact44, Shared02.fact61, Shared02.fact40, fact133, Shared02.fact21, Shared02.fact53, Shared02.fact28, Shared02.fact51, Shared02.fact41, Shared02.fact17, Shared02.fact35, Shared02.fact5, Shared02.fact48, Shared02.fact57, Shared02.fact45, Shared02.fact46, fact238, fact240, Shared02.fact19, fact239, Shared02.fact52, Shared02.fact47, Shared02.fact32, Shared02.fact27, Shared02.fact33, Shared02.fact22, Shared02.fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared02.fact14) (dec_false Shared02.fact16) (dec_false Shared02.fact49) (dec_false Shared02.fact2) (dec_false Shared02.fact44) (dec_true Shared02.fact61) (dec_true Shared02.fact40) (dec_true fact133) (dec_true Shared02.fact21) (dec_false Shared02.fact53) (dec_false Shared02.fact28) (dec_true Shared02.fact51) (dec_true Shared02.fact41) (dec_false Shared02.fact17) (dec_false Shared02.fact35) (dec_false Shared02.fact5) (dec_false Shared02.fact48) (dec_false Shared02.fact57) (dec_true Shared02.fact45) (dec_false Shared02.fact46) (dec_true fact238) (dec_true fact240) (dec_true Shared02.fact19) (dec_true fact239) (dec_false Shared02.fact52) (dec_true Shared02.fact47) (dec_true Shared02.fact32) (dec_true Shared02.fact27) (dec_true Shared02.fact33) (dec_true Shared02.fact22) (dec_true Shared02.fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared02.fact8, Shared02.fact56⟩, realises186⟩
-- 0000010000001000000000000001111: sum(arcless-hereditarily-decomposable-continuum, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) := ⟨fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact263, fact264, fact265, fact266, fact267, fact270, fact269, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  Core.mk_realises 2013270048 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact270) (dec_false fact269) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact275, fact276⟩, realises193⟩
-- 0000010000001001110000000001111: sum(arcless-hereditarily-decomposable-continuum, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  Core.mk_realises 2013499424 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), inferInstance, ⟨fact308, fact309⟩, realises194⟩
-- 0000010000001000110000000001111: product(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) := ⟨fact310, fact312, fact313, fact314, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact342, fact343, fact344, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  Core.mk_realises 2013466656 (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact342) (dec_true fact343) (dec_true fact344) (dec_true fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), inferInstance, ⟨fact350, fact351⟩, realises195⟩
-- 0000010000001000110100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) := ⟨fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact379, fact378, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  Core.mk_realises 2013990944 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact379) (dec_false fact378) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), inferInstance, ⟨fact384, fact385⟩, realises196⟩
-- 0000010000001001110100000001111: sum(arcless-hereditarily-decomposable-continuum, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  Core.mk_realises 2014023712 (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_true fact414) (dec_true fact415) (dec_true fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact417, fact418⟩, realises198⟩
-- 0000010000001000010000000001111: product(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) := ⟨fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact449, fact450, fact451, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  Core.mk_realises 2013401120 (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact454, fact455⟩, realises201⟩
-- 0000010000001000010100000001111: sum(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) := ⟨fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact483, fact482, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  Core.mk_realises 2013925408 (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact482) (dec_true fact484) (dec_true fact485) (dec_true fact486) (dec_true fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact488, fact489⟩, realises202⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
