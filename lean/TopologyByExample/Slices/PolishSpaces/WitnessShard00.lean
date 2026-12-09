/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
private noncomputable abbrev sp0 := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private theorem fact0 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact1 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact0 Shared00.fact149 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h4 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h5 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h8 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h9 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact4 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact7 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact7 Shared00.fact156 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h18 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h19 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact10 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h24 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h25 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact12 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h30 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h31 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact14 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic25 _ _ _ fact0 fact16 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h38 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h39 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact17 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact20 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact21 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic10 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact23 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h46 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h47 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ fact22 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : ¬(DiscreteTopology (sp0)) :=
  have _h52 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic52 _ _ fact24 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h57 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ fact26 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact29 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact30 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact31 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : BaireSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact29 fact31 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact33 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact34 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic27 _ _ _ _ fact0 fact34 fact7 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact36 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h73 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h74 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic54 _ _ _ _ _ _ _ _ _ _ _ _ _ fact32 fact34 fact35 Shared00.fact177 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact37 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : ¬(ContractibleSpace (sp0)) :=
  propLogic50 _ _ _ fact37 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic55 _ _ _ Shared00.fact155 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact40 : ¬(CompactSpace (sp0)) :=
  have _h83 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h84 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic56 _ _ _ Shared00.fact143 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(LocallyCompactSpace (sp0)) :=
  have _h87 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h88 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact170 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(SigmaCompactSpace (sp0)) :=
  have _h91 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h92 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic56 _ _ _ Shared00.fact142 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact44 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  propLogic21 _ _ _ _ _ fact33 fact32 fact43 fact44 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ fact45 Shared00.fact172 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact47 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic50 _ _ _ fact35 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact48 : T2Space (sp0) :=
  propLogic1 _ _ _ fact33 Shared00.fact176 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic58 _ _ _ _ fact48 fact41 fact46 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact51 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact19 Shared00.fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact52 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact30 fact52 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact53 Shared00.fact140 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact55 : BaireSpace (sp0) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic23 _ _ _ _ _ fact1 fact51 fact55 fact49 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact59 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h123 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h124 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h128 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h127 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact0 fact4 h128
  exact h127
private theorem fact61 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h129 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h130 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic59 _ _ _ _ _ fact28 fact60 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h133 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h134 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ fact10 Shared00.fact173 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h137 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h138 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact163 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h141 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h142 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact162 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h145 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h146 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact160 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h149 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h150 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact159 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact68 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact67 Shared00.fact151 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : ¬(PreconnectedSpace (sp1)) :=
  have _h157 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have h159 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h159
  have h161 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h161
  have h160 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h161
    exact (inferInstance))
  let : Nonempty ℕ := h160
  have _h158 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h164 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have h166 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h166
  have h168 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h168
  have h167 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h168
    exact (inferInstance))
  let : Nonempty ℕ := h167
  have _h165 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact71 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact72 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic61 _ _ _ fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact74 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact73 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact75 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact77 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ fact22 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact80 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ fact26 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact83 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact84 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h198 : Nonempty (ℕ → Bool) := inferInstance
  have h200 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h200
  have _h199 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h200
    exact (inferInstance))
  propLogic62 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact85 : ¬(CompactSpace (sp1)) :=
  propLogic62 _ _ _ fact84 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact86 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact31 fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact87 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact88 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact89 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact90 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact89 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact91 : LocallyCompactSpace (sp1) :=
  propLogic65 _ _ _ fact86 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact93 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact92 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact94 : SigmaCompactSpace (sp1) :=
  propLogic65 _ _ _ fact43 fact93 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact95 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ fact45 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact96 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact97 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact98 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic61 _ _ _ fact98 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact100 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic67 _ _ _ fact35 fact99 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact101 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact102 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact101 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h238 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h240 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h240
  have h242 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h242
  have h241 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h242
    exact (inferInstance))
  let : Nonempty ℕ := h241
  have _h239 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic68 _ _ _ _ _ _ _ _ _ _ _ fact0 fact102 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact105 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact106 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact105 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic39 _ _ _ _ _ _ fact53 fact67 fact0 fact86 fact4 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h253 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h255 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h255
  have h257 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h257
  have h256 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h257
    exact (inferInstance))
  let : Nonempty ℕ := h256
  have _h254 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic69 _ _ _ _ _ _ _ _ _ _ _ fact67 fact106 fact0 fact102 fact107 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic70 _ _ _ fact58 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact111 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact112 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact111 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact113 : SecondCountableTopology (sp1) :=
  propLogic65 _ _ _ fact19 fact112 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact115 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h272 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h263 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact113 fact115 h272
  exact h263
private theorem fact117 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact118 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact119 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic71 _ _ _ _ _ fact118 Shared02.fact61 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact120 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact121 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact120 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact122 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact119 fact121 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact123 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic65 _ _ _ fact117 fact122 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact124 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact125 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact126 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic65 _ _ _ fact124 fact125 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact127 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact124 fact19 fact31 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact128 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact129 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact130 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact129 Shared02.fact51 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact131 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic65 _ _ _ fact127 fact130 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact132 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact133 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact134 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic13 _ _ _ _ fact19 fact133 fact127 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact135 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h309 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h308 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact135 h309
    exact h308
private theorem fact137 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h311
  have _h310 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h311
    exact (inferInstance))
  propLogic72 _ _ _ Shared02.fact33 fact136 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact138 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic13 _ _ _ _ fact112 fact137 fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact139 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic65 _ _ _ fact134 fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact140 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic65 _ _ _ fact53 fact141 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact143 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic65 _ _ _ fact67 fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact144 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact148 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h330 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h331 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact149 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h334 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h335 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic73 _ _ _ Shared02.fact44 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact151 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact153 : T1Space (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact75 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact154 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact16 fact153 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact156 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic20 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact157 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact158 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact159 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact162 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact163 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact162 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact164 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact165 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact166 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
private theorem fact167 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact17 fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact168 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact149 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact148 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact170 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact38 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact171 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact170 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact172 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact173 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact172 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact174 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact173 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact176 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact175 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact177 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact38 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact178 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact179 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic78 _ _ fact178 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact180 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic57 _ _ _ Shared00.fact32 fact179 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h400 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h401 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 fact165 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact184 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact185 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact65 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h413 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic80 _ _ _ _ _ fact183 fact184 fact185 fact178 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact187 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared00.fact12 fact186 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact188 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact189 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact190 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact189 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact191 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact190 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact192 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact193 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact22 fact192 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact194 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h429 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h422 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact193 fact194 h429
  exact h422
private theorem fact196 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact197 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact196 fact185 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact198 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact18 fact197 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact199 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact200 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact19 fact199 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact202 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact23 fact201 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact203 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact58 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact204 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact205 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact206 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ _ fact192 fact205 fact201 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact207 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact46 fact206 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact208 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact6 fact183 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact209 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared00.fact42 fact184 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact210 : ¬(PreconnectedSpace (sp3)) :=
  have h460 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h460
  have _h459 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h462 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h462
  have _h461 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h462
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h466 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h466
  have _h465 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h468 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h468
  have _h467 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h468
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact212 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact151 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact214 : T1Space (sp3) :=
  propLogic74 _ _ _ fact154 Shared03.fact106 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact155 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic20 _ _ _ fact214 fact215 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact217 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact157 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact218 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic50 _ _ _ fact158 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact159 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic50 _ _ _ fact161 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact221 : ¬(DiscreteTopology (sp3)) :=
  propLogic50 _ _ _ fact163 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact222 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic50 _ _ _ fact164 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact223 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic74 _ _ _ fact167 Shared03.fact88 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact224 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact210 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact226 : ¬(CompactSpace (sp3)) :=
  propLogic50 _ _ _ fact171 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact227 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ fact174 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact228 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic50 _ _ _ fact176 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact229 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact230 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic81 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h510 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h510
  have _h509 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h512 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h512
  have _h511 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h512
    exact (inferInstance))
  propLogic82 _ _ _ fact151 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact233 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact187 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact235 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact236 : SecondCountableTopology (sp3) :=
  propLogic74 _ _ _ fact193 Shared03.fact101 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic50 _ _ _ fact194 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h527 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h522 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact236 fact237 h527
  exact h522
private theorem fact239 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic74 _ _ _ fact198 Shared03.fact85 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact240 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact200 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact241 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact202 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact207 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic74 _ _ _ fact208 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact244 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic74 _ _ _ fact209 Shared03.fact102 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic41 _ _ _ Shared00.fact34 Shared00.fact25 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (Circle)))
private theorem fact246 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic8 _ _ fact245 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
private theorem fact247 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact248 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  have _h548 : Nonempty (ℕ → Bool) := inferInstance
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → Bool)))
private theorem fact249 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  have _h551 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → ℕ)))
private theorem fact250 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact44 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact251 : ¬(PreconnectedSpace (sp2)) :=
  propLogic83 _ _ _ _ _ fact248 fact249 fact250 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact252 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact45 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic84 _ _ _ _ _ fact248 fact249 fact252 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact254 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic84 _ _ _ _ _ fact248 fact249 fact150 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact251 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact256 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact255 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact257 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact258 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact76 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
private theorem fact259 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact257 fact258 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact260 : TotallyDisconnectedSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact101 fact165 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact261 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact108 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact262 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact67 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact263 : TotallySeparatedSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact261 fact262 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact264 : ZeroDimensionalSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact120 fact185 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact265 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic84 _ _ _ _ _ fact248 fact249 fact160 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact266 : ¬(DiscreteTopology (sp2)) :=
  propLogic83 _ _ _ _ _ fact248 fact249 fact162 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact267 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact98 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact268 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared02.fact69 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
private theorem fact269 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact267 fact268 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact270 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact271 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact270 fact166 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact272 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact252 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
private theorem fact273 : ¬(ContractibleSpace (sp2)) :=
  propLogic86 _ _ _ _ _ fact248 fact249 fact272 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact274 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic87 _ _ _ _ Shared02.fact54 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact275 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic83 _ _ _ _ _ fact248 fact249 fact274 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact276 : ¬(CompactSpace (sp2)) :=
  propLogic83 _ _ _ _ _ fact248 fact249 fact170 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact277 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic84 _ _ _ _ _ fact248 fact249 fact172 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact278 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact279 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic84 _ _ _ _ _ fact248 fact249 fact175 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact280 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact281 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic88 _ _ _ _ _ _ fact248 fact249 fact280 fact89 fact98 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact282 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic89 _ _ _ _ _ fact248 fact249 fact98 fact179 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact283 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ _ _ _ _ fact248 fact249 fact280 fact89 fact98 fact178 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact284 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact285 : SecondCountableTopology (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact111 fact192 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ _ _ _ _ _ fact248 fact249 fact280 fact285 fact89 fact98 fact178 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact287 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic92 _ _ _ _ _ fact248 fact249 fact140 fact183 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact289 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic93 _ _ _ _ _ fact264 fact288 fact285 fact266 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp2)))
private theorem fact290 : T1Space (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact247 fact153 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h635 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h632 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic94 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) fact264 fact285 fact290 h635
    exact h632
private theorem fact292 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic94 _ _ _ _ fact264 fact285 fact290 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact293 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic92 _ _ _ _ _ fact248 fact249 fact293 fact197 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact295 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact296 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic92 _ _ _ _ _ fact248 fact249 fact295 fact199 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact297 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic92 _ _ _ _ _ fact248 fact249 fact129 fact201 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact298 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact111 fact136 fact129 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact298 fact206 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact300 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic85 _ _ _ _ _ fact248 fact249 fact105 fact184 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact301 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h655 : Nonempty (ℕ → Bool) := inferInstance
  have _h656 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact302 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h659 : Nonempty (ℕ → Bool) := inferInstance
  have _h660 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact303 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact150 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact304 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact305 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact304 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact306 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact257 fact258 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact307 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact101 fact165 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact308 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact261 fact262 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact309 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact120 fact185 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact160 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact311 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact162 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact312 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact267 fact268 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact313 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact270 fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact314 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact315 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact301 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact316 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact170 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact317 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact173 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact318 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic56 _ _ _ fact175 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact319 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact320 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact280 fact319 fact92 fact320 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact322 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic50 _ _ _ fact321 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact323 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic57 _ _ _ fact98 fact179 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact324 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h703 : Nonempty (ℕ → Bool) := inferInstance
  have _h704 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic96 _ _ _ fact89 fact178 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact325 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact326 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h710 : Nonempty (ℕ → Bool) := inferInstance
  propLogic97 _ _ _ _ _ _ fact118 fact120 fact111 fact247 fact98 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ fact326 fact186 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact325 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact329 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact190 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact330 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact111 fact192 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact331 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact247 fact153 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h722 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h717 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic94 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact309 fact330 fact331 h722
    exact h717
private theorem fact333 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic94 _ _ _ _ fact185 fact192 fact153 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem fact334 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact128 fact333 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact335 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact293 fact197 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact295 fact199 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact129 fact201 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact338 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact298 fact206 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact140 fact183 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact340 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ fact105 fact184 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact341 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h740 : Nonempty (ℕ → ℕ) := inferInstance
  have h742 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h742
  have _h741 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h742
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact342 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h745 : Nonempty (ℕ → ℕ) := inferInstance
  have h747 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h747
  have _h746 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h747
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact343 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact150 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact344 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact341 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact345 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic8 _ _ fact344 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact258 Shared03.fact107 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact347 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact165 Shared03.fact97 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact348 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact262 Shared03.fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact349 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact185 Shared03.fact110 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact160 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact351 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact162 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact352 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact268 Shared03.fact98 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact353 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact166 Shared03.fact88 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact354 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact342 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic8 _ _ fact341 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact356 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact170 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact357 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact173 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact358 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact175 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic62 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact360 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h786 : Nonempty (ℕ → ℕ) := inferInstance
  have h788 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h788
  have _h787 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h788
    exact (inferInstance))
  propLogic99 _ _ _ fact150 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact363 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic29 _ _ _ fact186 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact365 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic70 _ _ _ fact190 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact366 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact192 Shared03.fact101 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact367 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact153 Shared03.fact106 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h803 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h798 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic94 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact349 fact366 fact367 h803
    exact h798
private theorem fact369 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact333 Shared03.fact83 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact370 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact197 Shared03.fact85 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact371 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact199 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact372 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact201 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact206 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact183 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact375 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact184 Shared03.fact102 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact376 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ Shared03.fact78 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact377 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic75 _ _ Shared03.fact79 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact378 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact379 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact376 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact380 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact381 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact380 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact382 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic100 _ _ _ _ fact96 fact247 fact381 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → Bool)))
private theorem fact383 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact384 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact385 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic87 _ _ _ _ Shared03.fact87 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact386 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact387 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact120 fact140 fact111 fact97 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact388 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact389 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact390 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic8 _ _ fact189 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact391 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic100 _ _ _ _ fact389 fact153 fact390 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → ℕ)))
private theorem fact392 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact393 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h851 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h850 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic94 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact185 fact192 fact153 h851
    exact h850
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact1, fact3, fact5, fact8, fact9, fact11, fact13, fact15, fact18, fact23, fact25, fact27, fact36, fact38, fact39, fact40, fact41, fact42, fact46, fact47, fact49, fact50, fact56, fact57, fact59, fact61, fact62, fact63, fact64, fact65, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact1) (dec_false fact3) (dec_false fact5) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact18) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact54, fact68⟩, realises1⟩
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact69, fact70, fact71, fact72, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact73, fact82, fact83, fact85, fact91, fact94, fact95, fact100, fact103, fact104, fact108, fact109, fact110, fact116, fact115, fact123, fact126, fact131, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact73) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_true fact91) (dec_true fact94) (dec_false fact95) (dec_false fact100) (dec_false fact103) (dec_false fact104) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact116) (dec_false fact115) (dec_true fact123) (dec_true fact126) (dec_true fact131) (dec_true fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact142, fact143⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact0, fact2, fact4, fact6, fact144, fact10, fact12, fact14, fact17, fact22, fact24, fact26, fact20, fact37, fact44, fact28, fact86, fact43, fact45, fact35, fact145, fact146, fact107, fact147, fact58, fact60, fact114, fact117, fact124, fact127, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact0) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact144) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact17) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact20) (dec_false fact37) (dec_true fact44) (dec_true fact28) (dec_true fact86) (dec_true fact43) (dec_false fact45) (dec_false fact35) (dec_false fact145) (dec_false fact146) (dec_false fact107) (dec_false fact147) (dec_false fact58) (dec_false fact60) (dec_false fact114) (dec_true fact117) (dec_true fact124) (dec_true fact127) (dec_true fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact53, fact67⟩, realises121⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact148, fact149, fact151, fact152, fact156, fact155, fact157, fact158, fact159, fact161, fact163, fact164, fact167, fact168, fact169, fact171, fact174, fact176, fact177, fact180, fact181, fact182, fact187, fact188, fact191, fact195, fact194, fact198, fact200, fact202, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact156) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact187) (dec_false fact188) (dec_false fact191) (dec_false fact195) (dec_false fact194) (dec_true fact198) (dec_true fact200) (dec_true fact202) (dec_true fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact208, fact209⟩, realises142⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact210, fact211, fact212, fact213, fact216, fact215, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact238, fact237, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact216) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact238) (dec_false fact237) (dec_true fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact243, fact244⟩, realises145⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared00.fact10, Shared00.fact9, Shared00.fact37, fact245, fact246, Shared00.fact44, Shared00.fact43, Shared00.fact45, Shared00.fact47, Shared00.fact41, Shared00.fact25, Shared00.fact39, Shared00.fact17, Shared00.fact11, Shared00.fact30, Shared00.fact3, Shared00.fact35, Shared00.fact13, Shared00.fact38, Shared00.fact32, Shared00.fact31, Shared00.fact2, Shared00.fact12, Shared00.fact0, Shared00.fact40, Shared00.fact33, Shared00.fact26, Shared00.fact18, Shared00.fact19, Shared00.fact23, Shared00.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared00.fact10) (dec_true Shared00.fact9) (dec_true Shared00.fact37) (dec_false fact245) (dec_false fact246) (dec_false Shared00.fact44) (dec_false Shared00.fact43) (dec_false Shared00.fact45) (dec_false Shared00.fact47) (dec_false Shared00.fact41) (dec_false Shared00.fact25) (dec_false Shared00.fact39) (dec_true Shared00.fact17) (dec_false Shared00.fact11) (dec_false Shared00.fact30) (dec_true Shared00.fact3) (dec_true Shared00.fact35) (dec_true Shared00.fact13) (dec_false Shared00.fact38) (dec_false Shared00.fact32) (dec_true Shared00.fact31) (dec_true Shared00.fact2) (dec_true Shared00.fact12) (dec_true Shared00.fact0) (dec_false Shared00.fact40) (dec_false Shared00.fact33) (dec_false Shared00.fact26) (dec_true Shared00.fact18) (dec_true Shared00.fact19) (dec_true Shared00.fact23) (dec_true Shared00.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared00.fact6, Shared00.fact42⟩, realises153⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact251, fact253, fact254, fact255, fact256, fact259, fact260, fact263, fact264, fact265, fact266, fact269, fact271, fact273, fact275, fact276, fact278, fact279, fact281, fact282, fact283, fact284, fact286, fact287, fact289, fact291, fact292, fact294, fact296, fact297, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact259) (dec_true fact260) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_true fact269) (dec_true fact271) (dec_false fact273) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact289) (dec_true fact291) (dec_true fact292) (dec_true fact294) (dec_true fact296) (dec_true fact297) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact288, fact300⟩, realises159⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact322, fact323, fact324, fact325, fact327, fact328, fact329, fact332, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact332) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact339, fact340⟩, realises177⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_true fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact374, fact375⟩, realises179⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨fact376, fact377, fact378, fact379, fact382, fact257, fact101, fact261, fact120, fact383, fact97, fact267, fact270, fact384, fact385, fact118, fact89, fact92, fact321, fact98, fact96, fact386, fact326, fact320, fact387, fact135, fact128, fact293, fact295, fact129, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact382) (dec_true fact257) (dec_true fact101) (dec_true fact261) (dec_true fact120) (dec_false fact383) (dec_false fact97) (dec_true fact267) (dec_true fact270) (dec_false fact384) (dec_false fact385) (dec_true fact118) (dec_true fact89) (dec_true fact92) (dec_false fact321) (dec_false fact98) (dec_true fact96) (dec_true fact386) (dec_true fact326) (dec_true fact320) (dec_false fact387) (dec_true fact135) (dec_true fact128) (dec_true fact293) (dec_true fact295) (dec_true fact129) (dec_true fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨fact140, fact105⟩, realises185⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨fact250, fact252, fact150, fact388, fact391, fact258, fact165, fact262, fact185, fact160, fact162, fact268, fact166, fact272, fact274, fact170, fact173, fact175, fact178, fact179, fact389, fact393, fact186, fact392, fact190, fact394, fact333, fact197, fact199, fact201, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false fact250) (dec_false fact252) (dec_false fact150) (dec_false fact388) (dec_false fact391) (dec_true fact258) (dec_true fact165) (dec_true fact262) (dec_true fact185) (dec_false fact160) (dec_false fact162) (dec_true fact268) (dec_true fact166) (dec_false fact272) (dec_false fact274) (dec_false fact170) (dec_false fact173) (dec_false fact175) (dec_true fact178) (dec_false fact179) (dec_true fact389) (dec_true fact393) (dec_true fact186) (dec_true fact392) (dec_false fact190) (dec_true fact394) (dec_true fact333) (dec_true fact197) (dec_true fact199) (dec_true fact201) (dec_true fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨fact183, fact184⟩, realises186⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
