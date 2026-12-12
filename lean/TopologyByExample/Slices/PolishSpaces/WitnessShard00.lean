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
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.Solutions.TbeOp5490
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.Operators.Wedge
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
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesExamples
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
private noncomputable abbrev sp0 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private theorem fact0 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact1 : PreconnectedSpace (sp0) :=
  propLogic8 _ _ _ fact0 Shared03.fact222 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h5 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h7 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact7 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h11 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact9 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact10 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic111 _ _ _ fact9 Shared03.fact242 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h20 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h21 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h26 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact14 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h32 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact16 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic25 _ _ _ fact0 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h40 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h41 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact22 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact23 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic36 _ _ _ fact21 fact23 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h48 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic94 _ _ _ fact24 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : ¬(DiscreteTopology (sp0)) :=
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic60 _ _ fact26 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h59 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h60 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic112 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact31 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact33 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact34 : BaireSpace TopologyByExample.BucketHandle.Space :=
  propLogic8 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact35 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact36 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact37 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic23 _ _ _ _ fact0 fact36 fact9 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h75 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h76 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ fact34 fact36 fact37 Shared03.fact247 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact40 : ¬(ContractibleSpace (sp0)) :=
  propLogic94 _ _ _ fact39 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic114 _ _ _ Shared03.fact236 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(CompactSpace (sp0)) :=
  have _h85 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h86 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic86 _ _ _ Shared03.fact215 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(LocallyCompactSpace (sp0)) :=
  have _h89 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h90 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared03.fact238 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : ¬(SigmaCompactSpace (sp0)) :=
  have _h93 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h94 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic86 _ _ _ Shared03.fact214 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact45 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact47 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  propLogic38 _ _ _ _ _ fact35 fact34 fact45 fact46 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic109 _ _ _ fact47 Shared03.fact240 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic94 _ _ _ fact37 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact50 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h106 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h107 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic86 _ _ _ Shared03.fact249 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact51 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ fact50 fact48 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact52 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact53 : SecondCountableTopology (sp0) :=
  propLogic8 _ _ _ fact21 Shared03.fact227 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic8 _ _ _ fact32 fact54 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic8 _ _ _ fact55 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact57 : BaireSpace (sp0) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic116 _ _ _ _ _ fact1 fact53 fact57 fact51 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h127 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h128 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic112 _ _ _ fact60 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h132 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h131 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic37 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact0 fact6 h132
  exact h131
private theorem fact63 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h133 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h134 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic117 _ _ _ _ _ fact30 fact62 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h137 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h138 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic111 _ _ _ fact12 Shared03.fact243 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h141 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h142 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared03.fact232 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h145 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h146 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared03.fact231 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h149 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h150 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared03.fact229 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h153 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h154 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared03.fact228 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic8 _ _ _ fact69 Shared03.fact224 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty (ℕ → Bool) := by
  have h163 : Nonempty (ℕ → Bool) := inferInstance
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty ℕ := by
  have h166 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h166
  have h165 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h166
    exact (inferInstance))
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h164 : Nonempty (ℕ → Bool) := condition71
  let : Nonempty (ℕ → Bool) := h164
  have h167 : Nonempty ℕ := condition72
  let : Nonempty ℕ := h167
  have h162 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h162
private theorem fact74 : ¬(PreconnectedSpace (sp1)) :=
  have _h161 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h168 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic108 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h171 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h172 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic48 _ _ _ fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic48 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic48 _ _ _ fact24 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact85 : ¬(DiscreteTopology (sp1)) :=
  propLogic48 _ _ _ fact26 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact86 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic48 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact87 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact88 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact89 : ¬(CompactSpace (sp1)) :=
  propLogic49 _ _ _ Shared01.fact190 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact90 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic8 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact91 : LocallyCompactSpace (sp1) :=
  propLogic44 _ _ _ fact90 Shared01.fact213 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : SigmaCompactSpace (sp1) :=
  propLogic44 _ _ _ fact45 Shared01.fact230 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic69 _ _ _ fact37 Shared01.fact210 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h213 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h213
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h214 : Nontrivial TopologyByExample.BucketHandle.Space := condition95
  have _h215 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ fact0 Shared01.fact234 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact99 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic53 _ _ _ fact0 fact98 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic78 _ _ _ fact21 fact99 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h224 : Nontrivial TopologyByExample.BucketHandle.Space := condition95
  have _h225 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ fact69 Shared01.fact228 fact0 Shared01.fact234 fact100 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic71 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact104 : SecondCountableTopology (sp1) :=
  propLogic44 _ _ _ fact21 Shared01.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact105 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact106 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ fact105 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h236 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h231 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic36 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact104 fact106 h236
  exact h231
private theorem fact108 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact109 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic44 _ _ _ fact108 Shared01.fact207 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact110 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact111 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic44 _ _ _ fact110 Shared01.fact209 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact112 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic22 _ _ _ _ fact110 fact21 fact33 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact113 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic44 _ _ _ fact112 Shared01.fact201 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact114 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact115 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact116 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic19 _ _ _ _ fact21 fact115 fact112 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact117 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic44 _ _ _ fact116 Shared01.fact242 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic44 _ _ _ fact55 Shared01.fact192 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact119 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic44 _ _ _ fact69 Shared01.fact228 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact120 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact122 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty Circle := by
  have h266 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty (ℕ → ℕ) := by
  have h268 : Nonempty (ℕ → ℕ) := inferInstance
  exact h268
private theorem fact125 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h267 : Nonempty Circle := condition123
  have _h269 : Nonempty (ℕ → ℕ) := condition124
  propLogic108 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h272 : Nonempty Circle := condition123
  have _h273 : Nonempty (ℕ → ℕ) := condition124
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact127 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact129 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact354 Shared00.fact30 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact360 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic0 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact132 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact356 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact133 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact362 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact134 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact368 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact49 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact136 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact346 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact138 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact333 Shared00.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact140 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact141 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact143 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared01.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic109 _ _ _ Shared03.fact340 Shared00.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition146 : Nontrivial Circle := by
  have h314 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h314
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h315 : Nontrivial Circle := condition146
  have _h316 : Nonempty (ℕ → ℕ) := condition124
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact13 Shared00.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact149 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic8 _ _ _ Shared03.fact318 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact151 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic114 _ _ _ Shared00.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact152 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact324 Shared00.fact24 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact330 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h331 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h326 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic36 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact152 fact153 h331
  exact h326
private theorem fact155 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact320 Shared00.fact26 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact156 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact321 Shared00.fact32 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact157 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact326 Shared00.fact21 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact158 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact366 Shared00.fact57 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact316 Shared00.fact6 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact160 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact323 Shared00.fact52 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact161 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h345 : Nonempty Circle := condition123
  have _h346 : Nonempty (ℕ → Bool) := condition71
  propLogic108 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h349 : Nonempty Circle := condition123
  have _h350 : Nonempty (ℕ → Bool) := condition71
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact163 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact164 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic0 _ _ _ Shared03.fact355 Shared03.fact361 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact165 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact166 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact167 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic86 _ _ _ Shared03.fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h363 : Nontrivial Circle := condition146
  have _h364 : Nonempty (ℕ → Bool) := condition71
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact13 Shared03.fact61 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact169 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact170 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact171 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic114 _ _ _ Shared03.fact53 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition172 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := by
  have h374 : Nonempty Circle := condition123
  let : Nonempty Circle := h374
  have h373 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  exact h373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty Bool := by
  have h377 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h377
  have h376 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h377
    exact (inferInstance))
  exact h376
private theorem fact174 : ¬(PreconnectedSpace (sp3)) :=
  have _h375 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition172
  have _h378 : Nonempty Bool := condition173
  propLogic108 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h381 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition172
  have _h382 : Nonempty Bool := condition173
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact176 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic94 _ _ _ fact127 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact177 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact178 : T1Space (sp3) :=
  propLogic91 _ _ _ fact129 Shared03.fact59 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic94 _ _ _ fact130 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact181 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic94 _ _ _ fact132 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact182 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic94 _ _ _ fact133 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact183 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic94 _ _ _ fact134 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact184 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic94 _ _ _ fact135 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact185 : ¬(DiscreteTopology (sp3)) :=
  propLogic94 _ _ _ fact136 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic94 _ _ _ fact137 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact187 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic91 _ _ _ fact138 Shared02.fact65 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact188 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact189 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact190 : ¬(CompactSpace (sp3)) :=
  propLogic94 _ _ _ fact141 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact191 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic94 _ _ _ fact142 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact192 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic94 _ _ _ fact143 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic86 _ _ _ Shared02.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact194 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic96 _ _ _ Shared02.fact67 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h423 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := condition172
  have _h424 : Nonempty Bool := condition173
  propLogic121 _ _ _ fact127 Shared02.fact71 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact197 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic8 _ _ _ fact149 Shared03.fact45 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ Shared02.fact77 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact200 : SecondCountableTopology (sp3) :=
  propLogic91 _ _ _ fact152 Shared03.fact51 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic94 _ _ _ fact153 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h439 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h434 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic36 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact200 fact201 h439
  exact h434
private theorem fact203 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic91 _ _ _ fact155 Shared02.fact62 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact204 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic91 _ _ _ fact156 Shared02.fact63 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact205 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic91 _ _ _ fact157 Shared02.fact61 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact206 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic91 _ _ _ fact158 Shared02.fact86 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic91 _ _ _ fact159 Shared03.fact2 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact208 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic91 _ _ _ fact160 Shared03.fact55 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact209 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic20 _ _ _ Shared03.fact358 Shared03.fact339 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (Circle)))
private theorem fact210 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
private theorem fact211 : T0Space Bool :=
  propLogic4 _ _ Shared02.fact66 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
private theorem fact212 : TopologyByExample.HasClosedPoint Bool :=
  have _h461 : Nonempty Bool := condition173
  propLogic7 _ _ _ Shared03.fact7 fact211 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
private theorem fact213 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic122 _ _ fact212 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
private theorem fact214 : TopologyByExample.HasClosedPoint ℕ :=
  have _h466 : Nonempty ℕ := condition72
  propLogic2 _ _ Shared03.fact108 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
private theorem fact215 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic122 _ _ fact214 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
private theorem fact216 : ¬(PreconnectedSpace (sp2)) :=
  propLogic123 _ _ _ _ _ fact213 fact215 Shared00.fact13 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact213 fact215 Shared00.fact15 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact218 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact213 fact215 Shared00.fact45 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact219 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact220 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact221 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact63 Shared00.fact56 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact222 : TotallyDisconnectedSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact61 Shared00.fact39 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact223 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic3 _ _ Shared03.fact99 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact224 : TotallySeparatedSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact66 fact223 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact225 : ZeroDimensionalSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact50 Shared00.fact20 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact226 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact213 fact215 Shared00.fact49 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact227 : ¬(DiscreteTopology (sp2)) :=
  propLogic123 _ _ _ _ _ fact213 fact215 Shared00.fact27 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact228 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact48 Shared00.fact47 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact229 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact27 Shared00.fact40 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact230 : ¬(ContractibleSpace (sp2)) :=
  propLogic126 _ _ _ _ _ fact213 fact215 Shared00.fact16 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact231 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic123 _ _ _ _ _ fact213 fact215 Shared00.fact34 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact232 : ¬(CompactSpace (sp2)) :=
  propLogic123 _ _ _ _ _ fact213 fact215 Shared00.fact3 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact233 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact213 fact215 Shared00.fact43 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact234 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact235 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic124 _ _ _ _ _ fact213 fact215 Shared00.fact53 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact236 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic127 _ _ _ _ _ _ fact213 fact215 Shared03.fact40 Shared03.fact36 Shared03.fact31 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact237 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic128 _ _ _ _ _ fact213 fact215 Shared03.fact31 Shared00.fact42 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic129 _ _ _ _ _ _ _ fact213 fact215 Shared03.fact40 Shared03.fact36 Shared03.fact31 Shared00.fact41 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact240 : SecondCountableTopology (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact52 Shared00.fact24 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic130 _ _ _ _ _ _ _ _ fact213 fact215 Shared03.fact40 fact240 Shared03.fact36 Shared03.fact31 Shared00.fact41 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic131 _ _ _ _ _ fact213 fact215 Shared03.fact3 Shared00.fact6 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic70 _ _ _ _ _ fact225 fact243 fact240 fact227 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp2)))
private theorem fact245 : T1Space (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact60 Shared00.fact30 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h529 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h526 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic10 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) fact225 fact240 fact245 h529
    exact h526
private theorem fact247 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic10 _ _ _ _ fact225 fact240 fact245 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact248 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic131 _ _ _ _ _ fact213 fact215 Shared03.fact21 Shared00.fact26 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact249 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic131 _ _ _ _ _ fact213 fact215 Shared03.fact23 Shared00.fact32 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact250 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic131 _ _ _ _ _ fact213 fact215 Shared03.fact20 Shared00.fact21 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact251 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact67 Shared00.fact57 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact252 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic125 _ _ _ _ _ fact213 fact215 Shared03.fact56 Shared00.fact52 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h543 : Nonempty (ℕ → Bool) := condition71
  have _h544 : Nonempty (ℕ → ℕ) := condition124
  propLogic108 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h547 : Nonempty (ℕ → Bool) := condition71
  have _h548 : Nonempty (ℕ → ℕ) := condition124
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact256 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact257 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact258 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact63 Shared00.fact56 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact259 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact61 Shared00.fact39 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact260 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact66 fact223 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact261 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact50 Shared00.fact20 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact49 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact263 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact264 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact48 Shared00.fact47 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact265 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact27 Shared00.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact266 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact267 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact268 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact269 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact270 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic86 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact271 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic94 _ _ _ Shared03.fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact272 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic109 _ _ _ Shared03.fact31 Shared00.fact42 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h587 : Nonempty (ℕ → Bool) := condition71
  have _h588 : Nonempty (ℕ → ℕ) := condition124
  propLogic132 _ _ _ Shared03.fact36 Shared00.fact41 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact275 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic8 _ _ _ Shared03.fact18 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact276 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact277 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic114 _ _ _ Shared00.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact278 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact52 Shared00.fact24 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact279 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact60 Shared00.fact30 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h603 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h598 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic10 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact261 fact278 fact279 h603
    exact h598
private theorem fact281 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact19 Shared00.fact31 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact282 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact21 Shared00.fact26 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact283 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact23 Shared00.fact32 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact284 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact20 Shared00.fact21 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact285 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact67 Shared00.fact57 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact286 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact3 Shared00.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact287 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic91 _ _ _ Shared03.fact56 Shared00.fact52 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact288 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h619 : Nonempty (ℕ → ℕ) := condition124
  have _h620 : Nonempty Bool := condition173
  propLogic108 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h623 : Nonempty (ℕ → ℕ) := condition124
  have _h624 : Nonempty Bool := condition173
  propLogic108 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact290 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact291 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact293 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact56 Shared03.fact62 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact294 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact39 Shared03.fact46 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact295 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ fact223 Shared03.fact65 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact296 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact20 Shared03.fact49 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact49 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact298 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact299 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact47 Shared03.fact47 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact300 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact40 Shared02.fact65 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact301 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact302 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact303 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact304 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact305 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared02.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact307 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic46 _ _ _ Shared02.fact67 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h663 : Nonempty (ℕ → ℕ) := condition124
  have _h664 : Nonempty Bool := condition173
  propLogic133 _ _ _ Shared00.fact45 Shared02.fact71 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact310 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic31 _ _ _ Shared00.fact18 Shared03.fact45 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact312 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic71 _ _ _ Shared00.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact313 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact24 Shared03.fact51 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact314 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact30 Shared03.fact59 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h679 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h674 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic10 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact296 fact313 fact314 h679
    exact h674
private theorem fact316 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact31 Shared03.fact44 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact317 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact26 Shared02.fact62 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact318 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact32 Shared02.fact63 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact21 Shared02.fact61 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact320 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact57 Shared02.fact86 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact321 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact6 Shared03.fact2 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact322 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic44 _ _ _ Shared00.fact52 Shared03.fact55 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic6 _ _ Shared03.fact13 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact324 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic134 _ _ _ _ Shared03.fact30 Shared03.fact60 Shared03.fact58 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → Bool)))
private theorem fact325 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic6 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact326 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic4 _ _ Shared03.fact91 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact327 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic134 _ _ _ _ fact326 Shared00.fact30 Shared00.fact54 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → ℕ)))
private theorem fact328 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact329 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact328 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h707 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h706 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic10 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) Shared00.fact20 Shared00.fact24 Shared00.fact30 h707
    exact h706
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact1, fact5, fact7, fact10, fact11, fact13, fact15, fact17, fact20, fact25, fact27, fact29, fact38, fact40, fact41, fact42, fact43, fact44, fact48, fact49, fact51, fact52, fact58, fact59, fact61, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact1) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact20) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact56, fact70⟩, realises1⟩
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact74, fact75, fact76, fact77, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact78, fact87, fact88, fact89, fact91, fact92, fact93, fact94, fact96, fact97, fact101, fact102, fact103, fact107, fact106, fact109, fact111, fact113, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact78) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact107) (dec_false fact106) (dec_true fact109) (dec_true fact111) (dec_true fact113) (dec_true fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact118, fact119⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact0, fact2, fact6, fact8, fact120, fact12, fact14, fact16, fact19, fact24, fact26, fact28, fact22, fact39, fact46, fact30, fact90, fact45, fact47, fact37, fact98, fact121, fact100, fact122, fact60, fact62, fact105, fact108, fact110, fact112, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact0) (dec_false fact2) (dec_false fact6) (dec_false fact8) (dec_false fact120) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact22) (dec_false fact39) (dec_true fact46) (dec_true fact30) (dec_true fact90) (dec_true fact45) (dec_false fact47) (dec_false fact37) (dec_false fact98) (dec_false fact121) (dec_false fact100) (dec_false fact122) (dec_false fact60) (dec_false fact62) (dec_false fact105) (dec_true fact108) (dec_true fact110) (dec_true fact112) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact55, fact69⟩, realises121⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact125, fact126, fact127, fact128, fact131, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact147, fact148, fact149, fact150, fact151, fact154, fact153, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact131) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact154) (dec_false fact153) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact159, fact160⟩, realises142⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact161, fact162, Shared03.fact345, fact163, fact164, Shared03.fact361, Shared03.fact357, Shared03.fact363, Shared03.fact369, Shared03.fact348, Shared03.fact329, Shared03.fact347, Shared03.fact334, fact165, fact166, Shared03.fact313, Shared03.fact344, Shared03.fact352, fact167, Shared03.fact341, fact168, fact169, Shared03.fact319, fact170, fact171, Shared03.fact342, Shared03.fact331, Shared03.fact328, Shared03.fact332, Shared03.fact327, Shared03.fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact161) (dec_false fact162) (dec_false Shared03.fact345) (dec_false fact163) (dec_false fact164) (dec_false Shared03.fact361) (dec_false Shared03.fact357) (dec_false Shared03.fact363) (dec_false Shared03.fact369) (dec_false Shared03.fact348) (dec_false Shared03.fact329) (dec_false Shared03.fact347) (dec_true Shared03.fact334) (dec_false fact165) (dec_false fact166) (dec_true Shared03.fact313) (dec_true Shared03.fact344) (dec_true Shared03.fact352) (dec_false fact167) (dec_false Shared03.fact341) (dec_false fact168) (dec_false fact169) (dec_true Shared03.fact319) (dec_false fact170) (dec_false fact171) (dec_false Shared03.fact342) (dec_false Shared03.fact331) (dec_true Shared03.fact328) (dec_true Shared03.fact332) (dec_true Shared03.fact327) (dec_true Shared03.fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared03.fact317, Shared03.fact350⟩, realises144⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact174, fact175, fact176, fact177, fact180, fact179, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact202, fact201, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact180) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact202) (dec_false fact201) (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact207, fact208⟩, realises145⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared01.fact13, Shared01.fact12, Shared01.fact35, fact209, fact210, Shared03.fact360, Shared03.fact356, Shared03.fact362, Shared03.fact368, Shared01.fact40, Shared03.fact339, Shared03.fact346, Shared03.fact333, Shared01.fact14, Shared01.fact29, Shared03.fact312, Shared03.fact343, Shared03.fact351, Shared01.fact37, Shared03.fact340, Shared03.fact337, Shared03.fact336, Shared03.fact318, Shared03.fact335, Shared01.fact39, Shared03.fact338, Shared03.fact330, Shared03.fact320, Shared03.fact321, Shared03.fact326, Shared03.fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared01.fact13) (dec_true Shared01.fact12) (dec_true Shared01.fact35) (dec_false fact209) (dec_false fact210) (dec_false Shared03.fact360) (dec_false Shared03.fact356) (dec_false Shared03.fact362) (dec_false Shared03.fact368) (dec_false Shared01.fact40) (dec_false Shared03.fact339) (dec_false Shared03.fact346) (dec_true Shared03.fact333) (dec_false Shared01.fact14) (dec_false Shared01.fact29) (dec_true Shared03.fact312) (dec_true Shared03.fact343) (dec_true Shared03.fact351) (dec_false Shared01.fact37) (dec_false Shared03.fact340) (dec_true Shared03.fact337) (dec_true Shared03.fact336) (dec_true Shared03.fact318) (dec_true Shared03.fact335) (dec_false Shared01.fact39) (dec_false Shared03.fact338) (dec_false Shared03.fact330) (dec_true Shared03.fact320) (dec_true Shared03.fact321) (dec_true Shared03.fact326) (dec_true Shared03.fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared03.fact316, Shared03.fact323⟩, realises153⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact234, fact235, fact236, fact237, fact238, fact239, fact241, fact242, fact244, fact246, fact247, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact243, fact252⟩, realises159⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact280, fact281, fact282, fact283, fact284, fact285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact286, fact287⟩, realises177⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact321, fact322⟩, realises179⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨Shared03.fact13, Shared03.fact15, Shared03.fact37, fact323, fact324, Shared03.fact63, Shared03.fact61, Shared03.fact66, Shared03.fact50, Shared03.fact54, Shared03.fact22, Shared03.fact48, Shared03.fact27, Shared03.fact16, Shared03.fact26, Shared03.fact8, Shared03.fact36, Shared03.fact41, Shared03.fact42, Shared03.fact31, Shared03.fact30, Shared03.fact5, Shared03.fact18, Shared03.fact0, Shared03.fact53, Shared03.fact9, Shared03.fact19, Shared03.fact21, Shared03.fact23, Shared03.fact20, Shared03.fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false Shared03.fact13) (dec_false Shared03.fact15) (dec_false Shared03.fact37) (dec_false fact323) (dec_false fact324) (dec_true Shared03.fact63) (dec_true Shared03.fact61) (dec_true Shared03.fact66) (dec_true Shared03.fact50) (dec_false Shared03.fact54) (dec_false Shared03.fact22) (dec_true Shared03.fact48) (dec_true Shared03.fact27) (dec_false Shared03.fact16) (dec_false Shared03.fact26) (dec_true Shared03.fact8) (dec_true Shared03.fact36) (dec_true Shared03.fact41) (dec_false Shared03.fact42) (dec_false Shared03.fact31) (dec_true Shared03.fact30) (dec_true Shared03.fact5) (dec_true Shared03.fact18) (dec_true Shared03.fact0) (dec_false Shared03.fact53) (dec_true Shared03.fact9) (dec_true Shared03.fact19) (dec_true Shared03.fact21) (dec_true Shared03.fact23) (dec_true Shared03.fact20) (dec_true Shared03.fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact3, Shared03.fact56⟩, realises185⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared00.fact13, Shared00.fact15, Shared00.fact45, fact325, fact327, Shared00.fact56, Shared00.fact39, fact223, Shared00.fact20, Shared00.fact49, Shared00.fact27, Shared00.fact47, Shared00.fact40, Shared00.fact16, Shared00.fact34, Shared00.fact3, Shared00.fact44, Shared00.fact53, Shared00.fact41, Shared00.fact42, fact326, fact329, Shared00.fact18, fact328, Shared00.fact48, fact330, Shared00.fact31, Shared00.fact26, Shared00.fact32, Shared00.fact21, Shared00.fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared00.fact13) (dec_false Shared00.fact15) (dec_false Shared00.fact45) (dec_false fact325) (dec_false fact327) (dec_true Shared00.fact56) (dec_true Shared00.fact39) (dec_true fact223) (dec_true Shared00.fact20) (dec_false Shared00.fact49) (dec_false Shared00.fact27) (dec_true Shared00.fact47) (dec_true Shared00.fact40) (dec_false Shared00.fact16) (dec_false Shared00.fact34) (dec_false Shared00.fact3) (dec_false Shared00.fact44) (dec_false Shared00.fact53) (dec_true Shared00.fact41) (dec_false Shared00.fact42) (dec_true fact326) (dec_true fact329) (dec_true Shared00.fact18) (dec_true fact328) (dec_false Shared00.fact48) (dec_true fact330) (dec_true Shared00.fact31) (dec_true Shared00.fact26) (dec_true Shared00.fact32) (dec_true Shared00.fact21) (dec_true Shared00.fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared00.fact6, Shared00.fact52⟩, realises186⟩
-- 0010000000001000110100100111111: solution(tbe-op-5490)
namespace Solution193
open TopologicalSpace
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule11 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule12 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule13 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule14 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule15 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule16 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
    TopologyByExample.separable_cdh_t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule17 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule18 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule19 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule20 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule21 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule22 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule23 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule24 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule25 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule26 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule27 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule28 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule29 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule30 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule31 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule32 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule33 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule34 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_cdh_noIsolatedPoint_homogeneous h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule35 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule36 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.RigidSpace X] [TopologicalSpace.SeparableSpace X] :
    Subsingleton X :=
    TopologyByExample.cdh_rigid_separable_subsingleton
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule37 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule38 (X : Type u) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule39 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule40 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [CompletelyNormalSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfileRule41 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(TopologyByExample.HomogeneousSpace X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : LocallyConnectedSpace X) (h5 : TopologicalSpace.SeparableSpace X) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(PreconnectedSpace X)) ∧
    (¬(TopologyByExample.PathPreconnectedSpace X)) ∧
    (LocallyConnectedSpace X) ∧
    (¬(TopologyByExample.BiconnectedSpace X)) ∧
    (¬(TopologyByExample.HasDispersionPoint X)) ∧
    (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) ∧
    (¬(TotallyDisconnectedSpace X)) ∧
    (¬(TotallySeparatedSpace X)) ∧
    (¬(ZeroDimensionalSpace X)) ∧
    (¬(TopologyByExample.ScatteredSpace X)) ∧
    (¬(DiscreteTopology X)) ∧
    (¬(TopologyByExample.PunctiformSpace X)) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (¬(ContractibleSpace X)) ∧
    (¬(TopologyByExample.FixedPointProperty X)) ∧
    (¬(CompactSpace X)) ∧
    (LocallyCompactSpace X) ∧
    (SigmaCompactSpace X) ∧
    (¬(TopologyByExample.NowhereLocallyCompactSpace X)) ∧
    (TopologyByExample.HasIsolatedPoint X) ∧
    (¬(TopologyByExample.HomogeneousSpace X)) ∧
    (¬(TopologyByExample.BihomogeneousSpace X)) ∧
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (¬(TopologyByExample.RigidSpace X)) ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    (TopologyByExample.EmbeddableInRealLine X) ∧
    (TopologyByExample.DimAtMostOneSpace X) ∧
    (TopologyByExample.FiniteDimensionalSpace X) ∧
    (TopologyByExample.CountableDimensionalSpace X) ∧
    (TopologyByExample.WeaklyInfiniteDimensionalSpace X) := by
  have h6 : TopologicalSpace.MetrizableSpace X := (@deriveProfileRule2 X t h0)
  have h7 : SecondCountableTopology X := (@deriveProfileRule1 X t h6 h5)
  have h8 : BaireSpace X := (@deriveProfileRule3 X t h0)
  have h9 : ¬(PreconnectedSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx h7 h8 h1))
  have h10 : ¬(TopologyByExample.PathPreconnectedSpace X) := (fun hx ↦ h9 (@deriveProfileRule4 X t hx))
  have h11 : T2Space X := (@deriveProfileRule6 X t h3)
  have h12 : ¬(TopologyByExample.BihomogeneousSpace X) := (fun hx ↦ h2 (@deriveProfileRule9 X t hx))
  have h13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) := (fun hx ↦ h12 (@deriveProfileRule8 X t hx))
  have h14 : ¬(Subsingleton X) := (fun hx ↦ h13 (@deriveProfileRule7 X t hx))
  have h15 : ¬(TopologyByExample.BiconnectedSpace X) := (fun hx ↦ h14 (@deriveProfileRule5 X t hx h11 h4))
  have h16 : ¬(TopologyByExample.HasDispersionPoint X) := (fun hx ↦ h15 (@deriveProfileRule10 X t hx))
  have h17 : ¬(DiscreteTopology X) := (fun hx ↦ h13 (@deriveProfileRule12 X t hx))
  have h18 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := (fun hx ↦ h17 (@deriveProfileRule11 X t h0 h4 hx))
  have h19 : ¬(TotallyDisconnectedSpace X) := (fun hx ↦ h17 (@deriveProfileRule13 X t h4 hx))
  have h20 : ¬(TotallySeparatedSpace X) := (fun hx ↦ h19 (@deriveProfileRule14 X t hx))
  have h21 : T0Space X := (@deriveProfileRule16 X t h5 h1)
  have h22 : ¬(ZeroDimensionalSpace X) := (fun hx ↦ h20 (@deriveProfileRule15 X t hx h21))
  have h23 : LocallyPathConnectedSpace X := (@deriveProfileRule19 X t h0 h4)
  have h24 : TopologyByExample.LocallyArcConnectedSpace X := (@deriveProfileRule18 X t h11 h23)
  have h25 : ¬(TopologyByExample.ScatteredSpace X) := (fun hx ↦ h17 (@deriveProfileRule17 X t h24 hx))
  have h26 : ¬(TopologyByExample.PunctiformSpace X) := (fun hx ↦ h18 (@deriveProfileRule20 X t hx))
  have h27 : TopologyByExample.EmbeddableInRealLine X := (@deriveProfileRule22 X t h7 h3)
  have h28 : TopologyByExample.HasCountableDispersionSet X := (@deriveProfileRule21 X t h27)
  have h29 : ¬(TopologyByExample.AcyclicSpace X) := (fun hx ↦ h9 (@deriveProfileRule24 X t hx))
  have h30 : ¬(ContractibleSpace X) := (fun hx ↦ h29 (@deriveProfileRule23 X t hx))
  have h31 : ¬(TopologyByExample.FixedPointProperty X) := (fun hx ↦ h9 (@deriveProfileRule25 X t hx))
  have h32 : ¬(CompactSpace X) := (fun hx ↦ h19 (@deriveProfileRule26 X t hx h27 h1))
  have h33 : LocallyCompactSpace X := (@deriveProfileRule27 X t h4 h27)
  have h34 : ParacompactSpace X := (@deriveProfileRule31 X t h6)
  have h35 : TopologyByExample.MetacompactSpace X := (@deriveProfileRule30 X t h34)
  have h36 : LindelofSpace X := (@deriveProfileRule29 X t h5 h35)
  have h37 : WeaklyLocallyCompactSpace X := (@deriveProfileRule32 X t h33)
  have h38 : SigmaCompactSpace X := (@deriveProfileRule28 X t h36 h37)
  have h39 : ¬(TopologyByExample.NowhereLocallyCompactSpace X) := (fun hx ↦ h22 (@deriveProfileRule33 X t h27 hx))
  have h40 : TopologyByExample.HasIsolatedPoint X := Classical.byContradiction (fun hx ↦ h2 (@deriveProfileRule34 X t h4 h27 h1 hx))
  have h41 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h12 (@deriveProfileRule35 X t hx))
  have h42 : ¬(TopologyByExample.RigidSpace X) := (fun hx ↦ h14 (@deriveProfileRule36 X t h1 hx h5))
  have h43 : TopologyByExample.DimAtMostOneSpace X := (@deriveProfileRule37 X t h27)
  have h44 : TopologyByExample.FiniteDimensionalSpace X := (@deriveProfileRule38 X t h43)
  have h45 : TopologyByExample.CountableDimensionalSpace X := (@deriveProfileRule39 X t h27)
  have h46 : CompletelyNormalSpace X := (@deriveProfileRule41 X t h3)
  have h47 : TopologyByExample.WeaklyInfiniteDimensionalSpace X := (@deriveProfileRule40 X t h7 h46 h45)
  exact ⟨h0, h5, h9, h10, h4, h15, h16, h18, h19, h20, h22, h25, h17, h26, h28, h30, h31, h32, h33, h38, h39, h40, h2, h12, h1, h41, h42, h3, h27, h43, h44, h45, h47⟩

set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem profile : ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(PreconnectedSpace X)) ∧
    (¬(TopologyByExample.PathPreconnectedSpace X)) ∧
    (LocallyConnectedSpace X) ∧
    (¬(TopologyByExample.BiconnectedSpace X)) ∧
    (¬(TopologyByExample.HasDispersionPoint X)) ∧
    (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) ∧
    (¬(TotallyDisconnectedSpace X)) ∧
    (¬(TotallySeparatedSpace X)) ∧
    (¬(ZeroDimensionalSpace X)) ∧
    (¬(TopologyByExample.ScatteredSpace X)) ∧
    (¬(DiscreteTopology X)) ∧
    (¬(TopologyByExample.PunctiformSpace X)) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (¬(ContractibleSpace X)) ∧
    (¬(TopologyByExample.FixedPointProperty X)) ∧
    (¬(CompactSpace X)) ∧
    (LocallyCompactSpace X) ∧
    (SigmaCompactSpace X) ∧
    (¬(TopologyByExample.NowhereLocallyCompactSpace X)) ∧
    (TopologyByExample.HasIsolatedPoint X) ∧
    (¬(TopologyByExample.HomogeneousSpace X)) ∧
    (¬(TopologyByExample.BihomogeneousSpace X)) ∧
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) ∧
    (¬(TopologyByExample.RigidSpace X)) ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    (TopologyByExample.EmbeddableInRealLine X) ∧
    (TopologyByExample.DimAtMostOneSpace X) ∧
    (TopologyByExample.FiniteDimensionalSpace X) ∧
    (TopologyByExample.CountableDimensionalSpace X) ∧
    (TopologyByExample.WeaklyInfiniteDimensionalSpace X) := by
  obtain ⟨X, t, a0, a1, a2, a3, a4, a5⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp5490.proved
  exact ⟨X, t, deriveProfile X a0 a1 a2 a3 a4 a5⟩
end Solution193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) := by
  obtain ⟨X, t, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32⟩ := Solution193.profile
  exact ⟨X, t, ⟨h0, h1⟩, Core.mk_realises (X := X) 2118848516 (dec_false h2) (dec_false h3) (dec_true h4) (dec_false h5) (dec_false h6) (dec_false h7) (dec_false h8) (dec_false h9) (dec_false h10) (dec_false h11) (dec_false h12) (dec_false h13) (dec_true h14) (dec_false h15) (dec_false h16) (dec_false h17) (dec_true h18) (dec_true h19) (dec_false h20) (dec_true h21) (dec_false h22) (dec_false h23) (dec_true h24) (dec_false h25) (dec_false h26) (dec_true h27) (dec_true h28) (dec_true h29) (dec_true h30) (dec_true h31) (dec_true h32)⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) := realises193
end TopologyByExample.Slices.PolishSpaces.Witnesses
