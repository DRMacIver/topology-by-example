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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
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
  propLogic1 _ _ _ fact0 Shared01.fact359 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic69 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact7 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h11 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact9 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact10 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic135 _ _ _ fact9 Shared01.fact376 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h20 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h21 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h26 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact14 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h32 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact16 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ _ fact0 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h40 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h41 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact22 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact23 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic27 _ _ _ fact21 fact23 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h48 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic69 _ _ _ fact24 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : ¬(DiscreteTopology (sp2)) :=
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic42 _ _ fact26 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h59 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h60 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic136 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h63 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h64 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic136 _ _ _ fact22 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : ¬(ContractibleSpace (sp2)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic108 _ _ _ Shared01.fact369 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(CompactSpace (sp2)) :=
  have _h73 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h74 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic67 _ _ _ Shared01.fact352 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : ¬(LocallyCompactSpace (sp2)) :=
  have _h77 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h78 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic108 _ _ _ Shared01.fact371 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(SigmaCompactSpace (sp2)) :=
  have _h81 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h82 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic67 _ _ _ Shared01.fact351 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact38 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact39 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  have _h88 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact40 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic107 _ _ _ fact39 Shared01.fact373 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact42 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact43 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ _ _ fact0 fact43 fact9 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic69 _ _ _ fact44 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact46 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h101 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h102 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic67 _ _ _ Shared01.fact378 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic137 _ _ _ fact46 fact40 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact49 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact21 Shared01.fact361 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact41 fact38 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact50 Shared01.fact353 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact52 : BaireSpace (sp2) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact53 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic96 _ _ _ _ _ fact1 fact49 fact52 fact47 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact56 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h120 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h121 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic136 _ _ _ fact55 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h125 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h124 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact0 fact6 h125
  exact h124
private theorem fact58 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h126 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h127 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic138 _ _ _ _ _ fact37 fact57 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact59 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h130 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h131 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic135 _ _ _ fact12 Shared01.fact377 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact60 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h134 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h135 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic108 _ _ _ Shared01.fact368 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact61 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h138 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h139 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic108 _ _ _ Shared01.fact367 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h142 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h143 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic108 _ _ _ Shared01.fact363 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h146 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h147 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic108 _ _ _ Shared01.fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact65 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact64 Shared01.fact360 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty (ℕ → Bool) := by
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty ℕ := by
  have h159 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h159
  have h158 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h159
    exact (inferInstance))
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h157 : Nonempty (ℕ → Bool) := condition66
  let : Nonempty (ℕ → Bool) := h157
  have h160 : Nonempty ℕ := condition67
  let : Nonempty ℕ := h160
  have h155 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h155
private theorem fact69 : ¬(PreconnectedSpace (sp6)) :=
  have _h154 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h161 : Nonempty ((ℕ → Bool) × (ℕ)) := condition68
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h164 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h165 : Nonempty ((ℕ → Bool) × (ℕ)) := condition68
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact71 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic38 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact72 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact73 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic38 _ _ _ fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact74 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact75 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic38 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic38 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact77 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic38 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic38 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic38 _ _ _ fact24 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact80 : ¬(DiscreteTopology (sp6)) :=
  propLogic38 _ _ _ fact26 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic38 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact83 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact84 : ¬(CompactSpace (sp6)) :=
  propLogic48 _ _ _ Shared02.fact322 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact85 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact86 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact85 fact38 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact87 : LocallyCompactSpace (sp6) :=
  propLogic63 _ _ _ fact86 Shared02.fact374 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact88 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact89 : SigmaCompactSpace (sp6) :=
  propLogic63 _ _ _ fact88 Shared02.fact392 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact90 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic38 _ _ _ fact39 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact91 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic52 _ _ _ fact44 Shared02.fact367 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h210 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h210
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h211 : Nontrivial TopologyByExample.BucketHandle.Space := condition92
  have _h212 : Nonempty ((ℕ → Bool) × (ℕ)) := condition68
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ fact0 Shared02.fact396 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact96 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic15 _ _ _ fact0 fact95 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact97 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic105 _ _ _ fact21 fact96 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h221 : Nontrivial TopologyByExample.BucketHandle.Space := condition92
  have _h222 : Nonempty ((ℕ → Bool) × (ℕ)) := condition68
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ fact64 Shared02.fact389 fact0 Shared02.fact396 fact97 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic54 _ _ _ fact55 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact101 : SecondCountableTopology (sp6) :=
  propLogic63 _ _ _ fact21 Shared02.fact352 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact102 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact103 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic38 _ _ _ fact102 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h233 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h228 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact101 fact103 h233
  exact h228
private theorem fact105 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact106 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic63 _ _ _ fact105 Shared02.fact345 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact107 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact108 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact107 Shared02.fact359 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact109 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact107 fact21 fact85 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact110 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact109 Shared02.fact336 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact111 : NormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic13 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact112 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic17 _ _ _ fact111 fact107 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact113 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact112 Shared02.fact400 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic63 _ _ _ fact50 Shared02.fact326 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic63 _ _ _ fact64 Shared02.fact389 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact116 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact117 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact118 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact120 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic16 _ _ _ Shared02.fact96 Shared02.fact105 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Circle)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
private theorem fact122 : TopologyByExample.HasClosedPoint ℕ :=
  have _h267 : Nonempty ℕ := condition67
  propLogic3 _ _ Shared03.fact111 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
private theorem fact123 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic72 _ _ fact122 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
private theorem fact124 : ¬(PreconnectedSpace (sp9)) :=
  propLogic141 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact13 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  propLogic142 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact46 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic142 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact45 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact127 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact128 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact129 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact398 Shared02.fact59 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact130 : TotallyDisconnectedSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact395 Shared02.fact39 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact131 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic23 _ _ Shared03.fact445 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact132 : TotallySeparatedSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared01.fact76 fact131 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact133 : ZeroDimensionalSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact343 Shared02.fact20 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic142 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact50 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(DiscreteTopology (sp9)) :=
  propLogic141 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact27 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact136 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared01.fact51 Shared02.fact48 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact137 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact360 Shared02.fact40 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(ContractibleSpace (sp9)) :=
  propLogic144 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact16 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic141 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact34 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(CompactSpace (sp9)) :=
  propLogic141 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact3 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact141 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic142 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact44 («conditional_rule.wedge-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic142 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact54 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic145 _ _ _ _ _ _ Shared01.fact31 fact123 Shared01.fact70 Shared03.fact409 Shared02.fact366 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact144 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic146 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact366 Shared02.fact42 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic147 _ _ _ _ _ _ _ Shared01.fact31 fact123 Shared01.fact70 Shared03.fact409 Shared02.fact366 Shared02.fact41 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact147 : SecondCountableTopology (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact351 Shared02.fact24 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic148 _ _ _ _ _ _ _ _ Shared01.fact31 fact123 Shared01.fact70 fact147 Shared03.fact409 Shared02.fact366 Shared02.fact41 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic149 _ _ _ _ _ Shared01.fact31 fact123 Shared03.fact397 Shared02.fact6 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic53 _ _ _ _ _ fact133 fact150 fact147 fact135 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp9)))
private theorem fact152 : T1Space (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact356 Shared02.fact30 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h328 : (ZeroDimensionalSpace (sp9)) → (SecondCountableTopology (sp9)) → (T1Space (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp9
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp9) := h1
      let : SecondCountableTopology (sp9) := h2
      let : T1Space (sp9) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)
    have h325 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic66 (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) (T1Space (sp9)) (ZeroDimensionalSpace (sp9)) fact133 fact147 fact152 h328
    exact h325
private theorem fact154 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic66 _ _ _ _ fact133 fact147 fact152 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp9)))
private theorem fact155 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic149 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact507 Shared02.fact26 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact156 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic149 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact510 Shared02.fact32 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact157 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic149 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact334 Shared02.fact21 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact158 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared02.fact520 Shared02.fact60 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic143 _ _ _ _ _ Shared01.fact31 fact123 Shared03.fact418 Shared02.fact53 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty (ℕ → ℕ) := by
  have h343 : Nonempty (ℕ → ℕ) := inferInstance
  exact h343
private theorem fact161 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h342 : Nonempty (ℕ → Bool) := condition66
  have _h344 : Nonempty (ℕ → ℕ) := condition160
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h347 : Nonempty (ℕ → Bool) := condition66
  have _h348 : Nonempty (ℕ → ℕ) := condition160
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact163 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact164 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact165 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact356 Shared02.fact30 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact166 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic30 _ _ Shared00.fact65 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact167 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic135 _ _ _ Shared01.fact38 fact166 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic105 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact169 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact398 Shared02.fact59 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact170 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact395 Shared02.fact39 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact171 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared01.fact76 fact131 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact172 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact343 Shared02.fact20 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact50 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact174 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact27 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact175 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared01.fact51 Shared02.fact48 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact176 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact360 Shared02.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact177 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact178 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact179 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact180 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact181 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic67 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact182 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared02.fact379 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic107 _ _ _ Shared02.fact366 Shared02.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h393 : Nonempty (ℕ → Bool) := condition66
  have _h394 : Nonempty (ℕ → ℕ) := condition160
  propLogic150 _ _ _ _ _ Shared03.fact409 Shared02.fact44 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared03.fact400 Shared02.fact18 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact188 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic108 _ _ _ Shared02.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact189 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact351 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h407 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h404 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic66 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact172 fact189 fact165 h407
    exact h404
private theorem fact191 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact333 Shared02.fact31 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact192 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact507 Shared02.fact26 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact510 Shared02.fact32 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact194 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact334 Shared02.fact21 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared02.fact520 Shared02.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared03.fact397 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact197 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic68 _ _ _ Shared03.fact418 Shared02.fact53 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty Bool := by
  have h425 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h425
  have h424 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h425
    exact (inferInstance))
  exact h424
private theorem fact199 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h423 : Nonempty (ℕ → ℕ) := condition160
  have _h426 : Nonempty Bool := condition198
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h429 : Nonempty (ℕ → ℕ) := condition160
  have _h430 : Nonempty Bool := condition198
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact201 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact203 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact30 Shared02.fact355 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic151 _ _ _ fact166 Shared01.fact37 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic105 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact206 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact59 Shared02.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact207 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact39 Shared02.fact394 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact208 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact131 Shared01.fact75 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact209 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact20 Shared02.fact342 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact50 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact211 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact212 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact48 Shared01.fact50 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact213 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact40 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact214 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact215 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact216 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact217 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact218 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic38 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared01.fact229 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact220 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h473 : Nonempty (ℕ → ℕ) := condition160
  have _h474 : Nonempty Bool := condition198
  propLogic152 _ _ _ Shared02.fact45 Shared01.fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact223 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic33 _ _ _ Shared02.fact18 Shared03.fact401 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact225 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic54 _ _ _ Shared02.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact226 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact24 Shared03.fact416 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h487 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h484 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic66 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact209 fact226 fact203 h487
    exact h484
private theorem fact228 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact31 Shared03.fact415 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact229 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact26 Shared01.fact220 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact230 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact32 Shared01.fact221 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact231 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact21 Shared01.fact219 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact232 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact60 Shared01.fact232 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact6 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact234 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic63 _ _ _ Shared02.fact53 Shared03.fact417 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact235 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic6 _ _ Shared01.fact13 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact236 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic105 _ _ _ Shared02.fact356 Shared01.fact38 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := (ℕ → Bool)))
private theorem fact237 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic6 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact238 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic105 _ _ _ Shared02.fact30 fact166 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := (ℕ → ℕ)))
private theorem fact239 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared00.fact66 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact240 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact241 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition242 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h515 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h515
private theorem fact243 : ¬(PreconnectedSpace (sp4)) :=
  have _h516 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h517 : Nonempty (ℕ → ℕ) := condition160
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact244 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h520 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h521 : Nonempty (ℕ → ℕ) := condition160
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact245 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact246 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact247 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact248 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic68 _ _ _ Shared01.fact394 Shared02.fact59 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact254 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact255 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic68 _ _ _ Shared01.fact411 Shared02.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact256 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact257 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact258 : ¬(CompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact259 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact260 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic107 _ _ _ Shared01.fact398 Shared02.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h560 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h560
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h561 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h562 : Nonempty (ℕ → ℕ) := condition160
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared02.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h567 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h568 : Nonempty (ℕ → ℕ) := condition160
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared02.fact53 Shared01.fact393 Shared02.fact39 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic108 _ _ _ Shared02.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact269 : SecondCountableTopology (sp4) :=
  propLogic68 _ _ _ Shared01.fact408 Shared02.fact24 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h579 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h574 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact269 fact270 h579
  exact h574
private theorem fact272 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic68 _ _ _ Shared00.fact18 Shared02.fact26 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact273 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared00.fact19 Shared02.fact32 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact274 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared00.fact20 Shared02.fact21 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic68 _ _ _ Shared00.fact36 Shared02.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic68 _ _ _ Shared01.fact382 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact277 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic68 _ _ _ Shared01.fact422 Shared02.fact53 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact278 : ¬(PreconnectedSpace (sp3)) :=
  have _h593 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h594 : Nonempty (ℕ → Bool) := condition66
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact279 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h597 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h598 : Nonempty (ℕ → Bool) := condition66
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact280 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact281 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact282 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact281 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact283 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact394 Shared02.fact398 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact284 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact285 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact288 : ¬(DiscreteTopology (sp3)) :=
  propLogic69 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact289 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact290 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic68 _ _ _ Shared01.fact411 Shared02.fact360 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact291 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact292 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact293 : CompactSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact380 Shared03.fact393 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact294 : LocallyCompactSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact401 Shared03.fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact295 : SigmaCompactSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact424 Shared03.fact420 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact297 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic107 _ _ _ Shared01.fact398 Shared02.fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h637 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h638 : Nonempty (ℕ → Bool) := condition66
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared02.fact395 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact300 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h643 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h644 : Nonempty (ℕ → Bool) := condition66
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared03.fact418 Shared01.fact393 Shared02.fact395 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact302 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic108 _ _ _ Shared02.fact383 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact303 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic155 _ _ _ _ _ Shared01.fact380 Shared03.fact393 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact304 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic69 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact305 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic68 _ _ _ Shared00.fact18 Shared02.fact507 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact306 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared00.fact19 Shared02.fact510 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact307 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared00.fact20 Shared02.fact334 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact308 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic68 _ _ _ Shared00.fact36 Shared02.fact520 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact382 Shared03.fact397 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact310 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic68 _ _ _ Shared01.fact422 Shared03.fact418 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact311 : ¬(PreconnectedSpace (sp7)) :=
  have _h667 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h668 : Nonempty ℕ := condition67
  propLogic67 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact312 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic105 _ _ _ Shared01.fact394 Shared01.fact397 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact313 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h673 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h674 : Nonempty ℕ := condition67
  propLogic69 _ _ _ fact312 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact314 : ¬(LocallyConnectedSpace (sp7)) :=
  have _h677 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h678 : Nonempty ℕ := condition67
  propLogic69 _ _ _ Shared01.fact386 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact315 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic135 _ _ _ Shared01.fact397 Shared02.fact11 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact316 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact315 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact317 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact394 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact318 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h687 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h688 : Nonempty ℕ := condition67
  propLogic69 _ _ _ Shared01.fact412 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact319 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h691 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h692 : Nonempty ℕ := condition67
  propLogic69 _ _ _ Shared01.fact428 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h695 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h696 : Nonempty ℕ := condition67
  propLogic69 _ _ _ Shared01.fact431 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h699 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h700 : Nonempty ℕ := condition67
  propLogic69 _ _ _ Shared01.fact419 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact322 : ¬(DiscreteTopology (sp7)) :=
  have _h703 : Nonempty ℕ := condition67
  propLogic42 _ _ Shared01.fact387 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact323 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h706 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h707 : Nonempty ℕ := condition67
  propLogic136 _ _ _ Shared01.fact413 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact324 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  have _h710 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h711 : Nonempty ℕ := condition67
  propLogic156 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact411 Shared03.fact86 Shared03.fact446 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact325 : ¬(ContractibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact326 : ¬(ContractibleSpace (sp7)) :=
  propLogic69 _ _ _ fact325 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic108 _ _ _ Shared02.fact33 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact328 : ¬(CompactSpace (sp7)) :=
  have _h720 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h721 : Nonempty ℕ := condition67
  propLogic67 _ _ _ Shared03.fact106 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact329 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact401 Shared03.fact96 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact330 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact424 Shared03.fact451 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic107 _ _ _ Shared01.fact405 Shared03.fact443 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic69 _ _ _ Shared01.fact398 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h732 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h733 : Nonempty ℕ := condition67
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared01.fact414 Shared03.fact446 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h738 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h739 : Nonempty ℕ := condition67
  propLogic158 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared01.fact408 Shared01.fact414 Shared03.fact446 Shared03.fact131 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact337 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h744 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h745 : Nonempty ℕ := condition67
  propLogic108 _ _ _ Shared03.fact128 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact338 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h748 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h749 : Nonempty ℕ := condition67
  propLogic138 _ _ _ _ _ Shared01.fact380 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact339 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h752 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h753 : Nonempty ℕ := condition67
  propLogic136 _ _ _ Shared01.fact389 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact340 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact400 Shared00.fact81 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact341 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared01.fact395 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact342 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic4 _ _ _ _ _ fact330 fact340 fact341 fact324 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact343 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact344 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact345 : SecondCountableTopology (sp7) :=
  propLogic1 _ _ _ Shared01.fact408 Shared03.fact436 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact346 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ Shared01.fact379 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact347 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact348 : CompletelyNormalSpace (sp7) :=
  have _h773 : Nonempty ℕ := condition67
  propLogic113 _ _ _ Shared03.fact85 fact347 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact349 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic57 _ _ _ _ fact345 fact348 fact344 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact350 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact382 Shared03.fact424 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact351 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared01.fact422 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact352 : ¬(PreconnectedSpace (sp8)) :=
  have _h781 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h782 : Nonempty ℕ := condition67
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact353 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h785 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h786 : Nonempty ℕ := condition67
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact354 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact355 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact356 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact355 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact357 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic68 _ _ _ Shared01.fact394 Shared03.fact456 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact358 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact359 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact362 : ¬(DiscreteTopology (sp8)) :=
  propLogic69 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact363 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact364 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic68 _ _ _ Shared01.fact411 Shared03.fact115 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact365 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact366 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact367 : ¬(CompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact368 : LocallyCompactSpace (sp8) :=
  propLogic68 _ _ _ Shared01.fact401 Shared03.fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact369 : SigmaCompactSpace (sp8) :=
  propLogic68 _ _ _ Shared01.fact424 Shared03.fact451 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact371 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic134 _ _ _ Shared03.fact433 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact372 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h825 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h826 : Nonempty ℕ := condition67
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared03.fact446 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact373 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact374 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h831 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h832 : Nonempty ℕ := condition67
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared03.fact131 Shared01.fact393 Shared03.fact446 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact375 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact376 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic108 _ _ _ Shared03.fact128 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact377 : SecondCountableTopology (sp8) :=
  propLogic68 _ _ _ Shared01.fact408 Shared03.fact436 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact378 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic69 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h843 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h838 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact377 fact378 h843
  exact h838
private theorem fact380 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic68 _ _ _ Shared00.fact18 Shared03.fact103 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact381 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic68 _ _ _ Shared00.fact19 Shared03.fact109 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact382 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic68 _ _ _ Shared00.fact20 Shared03.fact100 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact383 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic68 _ _ _ Shared00.fact36 Shared03.fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic68 _ _ _ Shared01.fact382 Shared03.fact424 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact385 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic68 _ _ _ Shared01.fact422 Shared03.fact131 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact386 : ¬(PreconnectedSpace (sp5)) :=
  have _h857 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h858 : Nonempty Bool := condition198
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h861 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h862 : Nonempty Bool := condition198
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact388 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact390 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact389 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact391 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact394 Shared02.fact397 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact392 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact393 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact396 : ¬(DiscreteTopology (sp5)) :=
  propLogic38 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact398 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic63 _ _ _ Shared01.fact411 Shared01.fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact399 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact401 : CompactSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact380 Shared03.fact392 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact402 : LocallyCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact401 Shared03.fact408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact403 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact424 Shared03.fact421 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic38 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact405 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic65 _ _ _ Shared03.fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact406 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h901 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h902 : Nonempty Bool := condition198
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared02.fact394 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact407 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact408 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h907 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h908 : Nonempty Bool := condition198
  propLogic140 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact422 Shared03.fact417 Shared01.fact393 Shared02.fact394 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact410 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic35 _ _ _ Shared01.fact230 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact411 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic159 _ _ _ _ _ Shared01.fact380 Shared03.fact392 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact412 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic38 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact413 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic63 _ _ _ Shared00.fact18 Shared01.fact220 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact414 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared00.fact19 Shared01.fact221 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact415 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared00.fact20 Shared01.fact219 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact416 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ Shared00.fact36 Shared01.fact232 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact382 Shared03.fact396 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact418 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact422 Shared03.fact417 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty TopologyByExample.MetricFan := by
  have h932 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h932
private theorem fact420 : ¬(PreconnectedSpace (sp0)) :=
  have _h931 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h933 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic48 _ _ _ Shared02.fact292 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact421 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h936 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h937 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ fact312 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact422 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h940 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h941 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact423 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic151 _ _ _ Shared01.fact397 Shared02.fact316 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact424 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact423 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact425 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact394 Shared02.fact318 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact426 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h950 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h951 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h954 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h955 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h958 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h959 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact429 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h962 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h963 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact430 : ¬(DiscreteTopology (sp0)) :=
  have _h966 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic42 _ _ Shared01.fact387 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact431 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h969 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h970 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic54 _ _ _ Shared01.fact413 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  have _h973 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h974 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact411 Shared02.fact282 Shared02.fact317 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : ¬(ContractibleSpace (sp0)) :=
  propLogic38 _ _ _ fact325 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact434 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic35 _ _ _ Shared02.fact305 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact435 : ¬(CompactSpace (sp0)) :=
  have _h981 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h982 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic48 _ _ _ Shared02.fact285 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : ¬(LocallyCompactSpace (sp0)) :=
  have _h985 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h986 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic35 _ _ _ Shared02.fact279 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : SigmaCompactSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact424 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic52 _ _ _ Shared01.fact405 Shared02.fact311 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact439 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic38 _ _ _ Shared01.fact398 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact440 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h995 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h996 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic160 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared01.fact414 Shared02.fact317 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact441 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact442 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1001 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1002 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared01.fact408 Shared01.fact414 Shared02.fact317 Shared02.fact314 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact444 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h1007 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1008 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic35 _ _ _ Shared02.fact313 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h1011 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1012 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic161 _ _ _ _ _ Shared01.fact380 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h1015 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1016 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic54 _ _ _ Shared01.fact389 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact447 : RegularSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact400 Shared02.fact312 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact448 : T1Space (sp0) :=
  propLogic33 _ _ _ Shared01.fact395 Shared02.fact302 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact449 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic4 _ _ _ _ _ fact437 fact447 fact448 fact432 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact450 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp0)))
private theorem fact451 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic33 _ _ _ Shared00.fact20 Shared02.fact293 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact452 : NormalSpace (sp0) :=
  propLogic47 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact380 Shared01.fact400 Shared01.fact408 Shared02.fact296 Shared02.fact295 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact453 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic17 _ _ _ fact452 fact450 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp0)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact382 Shared02.fact288 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic33 _ _ _ Shared01.fact422 Shared02.fact314 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : ¬(PreconnectedSpace (sp1)) :=
  have _h1037 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1038 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact457 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1041 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition242
  have _h1042 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact458 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact461 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact394 Shared02.fact318 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact462 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact412 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact419 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact466 : ¬(DiscreteTopology (sp1)) :=
  propLogic38 _ _ _ Shared01.fact387 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact467 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact413 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact468 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic63 _ _ _ Shared01.fact411 Shared02.fact306 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact469 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact470 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact471 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact285 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact472 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact279 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact473 : SigmaCompactSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact424 Shared02.fact315 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact474 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact475 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic65 _ _ _ Shared02.fact307 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact476 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1081 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition263
  have _h1082 : Nonempty TopologyByExample.MetricFan := condition419
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact393 Shared02.fact317 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact477 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact476 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact478 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic162 _ _ _ _ _ _ _ Shared01.fact408 Shared02.fact300 Shared02.fact286 Shared02.fact298 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact479 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact480 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic35 _ _ _ Shared02.fact313 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact481 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ _ Shared01.fact408 Shared02.fact300 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact482 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic38 _ _ _ Shared01.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1097 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1092 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact481 fact482 h1097
  exact h1092
private theorem fact484 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic63 _ _ _ Shared00.fact18 Shared02.fact297 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact485 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ Shared00.fact19 Shared02.fact304 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact486 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic63 _ _ _ Shared00.fact20 Shared02.fact293 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact487 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ Shared00.fact36 Shared02.fact319 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact488 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact382 Shared02.fact288 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact489 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ Shared01.fact422 Shared02.fact314 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact1, fact5, fact7, fact10, fact11, fact13, fact15, fact17, fact20, fact25, fact27, fact29, fact30, fact32, fact33, fact34, fact35, fact36, fact40, fact45, fact47, fact48, fact53, fact54, fact56, fact58, fact59, fact60, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact1) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact20) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact40) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact51, fact65⟩, realises1⟩
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact69, fact70, fact71, fact72, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact73, fact82, fact83, fact84, fact87, fact89, fact90, fact91, fact93, fact94, fact98, fact99, fact100, fact104, fact103, fact106, fact108, fact110, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact73) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact87) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact104) (dec_false fact103) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_true fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact114, fact115⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact0, fact2, fact6, fact8, fact116, fact12, fact14, fact16, fact19, fact24, fact26, fact28, fact22, fact31, fact117, fact37, fact86, fact88, fact39, fact44, fact95, fact118, fact97, fact119, fact55, fact57, fact102, fact105, fact107, fact109, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact0) (dec_false fact2) (dec_false fact6) (dec_false fact8) (dec_false fact116) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact22) (dec_false fact31) (dec_true fact117) (dec_true fact37) (dec_true fact86) (dec_true fact88) (dec_false fact39) (dec_false fact44) (dec_false fact95) (dec_false fact118) (dec_false fact97) (dec_false fact119) (dec_false fact55) (dec_false fact57) (dec_false fact102) (dec_true fact105) (dec_true fact107) (dec_true fact109) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact50, fact64⟩, realises121⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared02.fact69, Shared02.fact68, Shared02.fact95, fact120, fact121, Shared02.fact105, Shared02.fact104, Shared02.fact106, Shared02.fact108, Shared02.fact101, Shared02.fact82, Shared02.fact99, Shared02.fact90, Shared02.fact70, Shared02.fact89, Shared02.fact64, Shared02.fact94, Shared02.fact102, Shared02.fact98, Shared02.fact92, Shared02.fact91, Shared02.fact63, Shared02.fact71, Shared02.fact61, Shared02.fact100, Shared02.fact81, Shared02.fact83, Shared02.fact72, Shared02.fact73, Shared02.fact78, Shared02.fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared02.fact69) (dec_true Shared02.fact68) (dec_true Shared02.fact95) (dec_false fact120) (dec_false fact121) (dec_false Shared02.fact105) (dec_false Shared02.fact104) (dec_false Shared02.fact106) (dec_false Shared02.fact108) (dec_false Shared02.fact101) (dec_false Shared02.fact82) (dec_false Shared02.fact99) (dec_true Shared02.fact90) (dec_false Shared02.fact70) (dec_false Shared02.fact89) (dec_true Shared02.fact64) (dec_true Shared02.fact94) (dec_true Shared02.fact102) (dec_false Shared02.fact98) (dec_false Shared02.fact92) (dec_true Shared02.fact91) (dec_true Shared02.fact63) (dec_true Shared02.fact71) (dec_true Shared02.fact61) (dec_false Shared02.fact100) (dec_false Shared02.fact81) (dec_false Shared02.fact83) (dec_true Shared02.fact72) (dec_true Shared02.fact73) (dec_true Shared02.fact78) (dec_true Shared02.fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared02.fact67, Shared02.fact75⟩, realises153⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact148, fact149, fact151, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact150, fact159⟩, realises159⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact161, fact162, fact163, fact164, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact196, fact197⟩, realises177⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact199, fact200, fact201, fact202, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact227, fact228, fact229, fact230, fact231, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact233, fact234⟩, realises179⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨Shared01.fact13, Shared01.fact46, Shared03.fact413, fact235, fact236, Shared02.fact398, Shared02.fact395, Shared01.fact76, Shared02.fact343, Shared02.fact385, Shared02.fact347, Shared01.fact51, Shared02.fact360, Shared01.fact16, Shared01.fact26, Shared03.fact393, Shared03.fact409, Shared03.fact420, Shared02.fact379, Shared02.fact366, Shared02.fact365, Shared01.fact5, Shared03.fact400, Shared01.fact0, Shared02.fact383, Shared02.fact327, Shared02.fact333, Shared02.fact507, Shared02.fact510, Shared02.fact334, Shared02.fact520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false Shared01.fact13) (dec_false Shared01.fact46) (dec_false Shared03.fact413) (dec_false fact235) (dec_false fact236) (dec_true Shared02.fact398) (dec_true Shared02.fact395) (dec_true Shared01.fact76) (dec_true Shared02.fact343) (dec_false Shared02.fact385) (dec_false Shared02.fact347) (dec_true Shared01.fact51) (dec_true Shared02.fact360) (dec_false Shared01.fact16) (dec_false Shared01.fact26) (dec_true Shared03.fact393) (dec_true Shared03.fact409) (dec_true Shared03.fact420) (dec_false Shared02.fact379) (dec_false Shared02.fact366) (dec_true Shared02.fact365) (dec_true Shared01.fact5) (dec_true Shared03.fact400) (dec_true Shared01.fact0) (dec_false Shared02.fact383) (dec_true Shared02.fact327) (dec_true Shared02.fact333) (dec_true Shared02.fact507) (dec_true Shared02.fact510) (dec_true Shared02.fact334) (dec_true Shared02.fact520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact397, Shared03.fact418⟩, realises185⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared02.fact13, Shared02.fact46, Shared02.fact45, fact237, fact238, Shared02.fact59, Shared02.fact39, fact131, Shared02.fact20, Shared02.fact50, Shared02.fact27, Shared02.fact48, Shared02.fact40, Shared02.fact16, Shared02.fact34, Shared02.fact3, Shared02.fact44, Shared02.fact54, Shared02.fact41, Shared02.fact42, fact239, fact241, Shared02.fact18, fact240, Shared02.fact49, Shared02.fact43, Shared02.fact31, Shared02.fact26, Shared02.fact32, Shared02.fact21, Shared02.fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared02.fact13) (dec_false Shared02.fact46) (dec_false Shared02.fact45) (dec_false fact237) (dec_false fact238) (dec_true Shared02.fact59) (dec_true Shared02.fact39) (dec_true fact131) (dec_true Shared02.fact20) (dec_false Shared02.fact50) (dec_false Shared02.fact27) (dec_true Shared02.fact48) (dec_true Shared02.fact40) (dec_false Shared02.fact16) (dec_false Shared02.fact34) (dec_false Shared02.fact3) (dec_false Shared02.fact44) (dec_false Shared02.fact54) (dec_true Shared02.fact41) (dec_false Shared02.fact42) (dec_true fact239) (dec_true fact241) (dec_true Shared02.fact18) (dec_true fact240) (dec_false Shared02.fact49) (dec_true Shared02.fact43) (dec_true Shared02.fact31) (dec_true Shared02.fact26) (dec_true Shared02.fact32) (dec_true Shared02.fact21) (dec_true Shared02.fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared02.fact6, Shared02.fact53⟩, realises186⟩
-- 0000010000001000000000000001111: sum(arcless-hereditarily-decomposable-continuum, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact264, fact265, fact266, fact267, fact268, fact271, fact270, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  Core.mk_realises 2013270048 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact271) (dec_false fact270) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact276, fact277⟩, realises193⟩
-- 0000010000001001110000000001111: sum(arcless-hereditarily-decomposable-continuum, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  Core.mk_realises 2013499424 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), inferInstance, ⟨fact309, fact310⟩, realises194⟩
-- 0000010000001000110000000001111: product(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) := ⟨fact311, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact342, fact343, fact344, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  Core.mk_realises 2013466656 (dec_false fact311) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact342) (dec_true fact343) (dec_true fact344) (dec_true fact349)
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
