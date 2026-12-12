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
import TopologyByExample.Theorems.Door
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
  propLogic1 _ _ _ fact0 Shared01.fact348 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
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
  propLogic76 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact7 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h11 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact9 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact10 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic122 _ _ _ fact9 Shared01.fact370 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h20 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h21 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h26 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h27 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact14 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h32 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h33 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact16 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ _ fact0 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h40 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h41 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact22 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact23 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic19 _ _ _ fact21 fact23 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h48 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h49 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic76 _ _ _ fact24 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact26 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27 : ¬(DiscreteTopology (sp2)) :=
  have _h54 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic98 _ _ fact26 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact28 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h59 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h60 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic123 _ _ _ fact28 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact31 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact33 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact34 : BaireSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact35 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact36 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact37 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ _ _ fact0 fact36 fact9 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h75 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h76 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ _ _ fact34 fact36 fact37 Shared01.fact375 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact39 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact40 : ¬(ContractibleSpace (sp2)) :=
  propLogic76 _ _ _ fact39 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic114 _ _ _ Shared01.fact364 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact42 : ¬(CompactSpace (sp2)) :=
  have _h85 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h86 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic75 _ _ _ Shared01.fact341 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact43 : ¬(LocallyCompactSpace (sp2)) :=
  have _h89 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h90 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared01.fact366 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact44 : ¬(SigmaCompactSpace (sp2)) :=
  have _h93 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h94 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic75 _ _ _ Shared01.fact340 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact45 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact47 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  propLogic88 _ _ _ _ _ fact35 fact34 fact45 fact46 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic77 _ _ _ fact47 Shared01.fact368 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact49 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic76 _ _ _ fact37 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact50 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have _h106 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h107 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic75 _ _ _ Shared01.fact377 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact51 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic125 _ _ _ fact50 fact48 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact52 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact53 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact21 Shared01.fact353 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact32 fact54 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact55 Shared01.fact342 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact57 : BaireSpace (sp2) :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic126 _ _ _ _ _ fact1 fact53 fact57 fact51 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h127 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h128 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic123 _ _ _ fact60 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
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
  have h131 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact0 fact6 h132
  exact h131
private theorem fact63 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h133 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h134 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic127 _ _ _ _ _ fact30 fact62 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h137 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h138 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic122 _ _ _ fact12 Shared01.fact371 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h141 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h142 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared01.fact360 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have _h145 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h146 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared01.fact359 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have _h149 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h150 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared01.fact355 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact68 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have _h153 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h154 : Nonempty TopologyByExample.RigidRealPower := condition4
  propLogic114 _ _ _ Shared01.fact354 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact69 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact69 Shared01.fact350 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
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
private theorem fact74 : ¬(PreconnectedSpace (sp6)) :=
  have _h161 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h168 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h171 : Nonempty TopologyByExample.BucketHandle.Space := condition3
  have _h172 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic72 _ _ _ fact6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact78 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic72 _ _ _ fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic72 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic72 _ _ _ fact14 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic72 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic72 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic72 _ _ _ fact24 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact85 : ¬(DiscreteTopology (sp6)) :=
  propLogic72 _ _ _ fact26 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact86 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic72 _ _ _ fact28 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact87 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact88 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact89 : ¬(CompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact155 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact90 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact91 : LocallyCompactSpace (sp6) :=
  propLogic65 _ _ _ fact90 Shared02.fact217 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : SigmaCompactSpace (sp6) :=
  propLogic65 _ _ _ fact45 Shared02.fact241 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic72 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic99 _ _ _ fact37 Shared02.fact210 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h213 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h213
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h214 : Nontrivial TopologyByExample.BucketHandle.Space := condition95
  have _h215 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ fact0 Shared02.fact245 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact99 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic15 _ _ _ fact0 fact98 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic117 _ _ _ fact21 fact99 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h224 : Nontrivial TopologyByExample.BucketHandle.Space := condition95
  have _h225 : Nonempty ((ℕ → Bool) × (ℕ)) := condition73
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ fact69 Shared02.fact239 fact0 Shared02.fact245 fact100 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic100 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact104 : SecondCountableTopology (sp6) :=
  propLogic65 _ _ _ fact21 Shared02.fact197 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact105 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact106 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic72 _ _ _ fact105 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h236 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h231 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact104 fact106 h236
  exact h231
private theorem fact108 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact109 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic65 _ _ _ fact108 Shared02.fact193 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact110 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact111 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact110 Shared02.fact203 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact112 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact110 fact21 fact33 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact113 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact112 Shared02.fact188 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact114 : NormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic13 _ _ _ fact30 fact35 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact115 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic17 _ _ _ fact114 fact110 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact116 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ fact115 Shared02.fact250 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic65 _ _ _ fact55 Shared02.fact160 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact118 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic65 _ _ _ fact69 Shared02.fact239 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact122 : TopologyByExample.DoorSpace Bool :=
  propLogic0 _ _ Shared03.fact154 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty Bool := by
  have h269 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h269
  have h268 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h269
    exact (inferInstance))
  exact h268
private theorem fact124 : TopologyByExample.HasClosedPoint Bool :=
  have _h270 : Nonempty Bool := condition123
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
private theorem fact125 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic130 _ _ fact124 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
private theorem fact126 : TopologyByExample.DoorSpace ℕ :=
  propLogic0 _ _ Shared03.fact332 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
private theorem fact127 : TopologyByExample.HasClosedPoint ℕ :=
  have _h277 : Nonempty ℕ := condition72
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
private theorem fact128 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic130 _ _ fact127 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
private theorem fact129 : ¬(PreconnectedSpace (sp9)) :=
  propLogic131 _ _ _ _ _ fact125 fact128 Shared01.fact13 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact130 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  propLogic132 _ _ _ _ _ fact125 fact128 Shared01.fact15 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic132 _ _ _ _ _ fact125 fact128 Shared01.fact48 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact132 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact134 : TopologyByExample.TotallyPathDisconnectedSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact330 Shared01.fact55 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact135 : TotallyDisconnectedSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared02.fact244 Shared01.fact43 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact136 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic64 _ _ Shared03.fact395 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact137 : TotallySeparatedSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared01.fact124 fact136 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact138 : ZeroDimensionalSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact425 Shared01.fact21 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic132 _ _ _ _ _ fact125 fact128 Shared01.fact52 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(DiscreteTopology (sp9)) :=
  propLogic131 _ _ _ _ _ fact125 fact128 Shared01.fact31 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact141 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared01.fact110 Shared01.fact50 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact142 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared02.fact204 Shared01.fact44 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact143 : ¬(ContractibleSpace (sp9)) :=
  propLogic134 _ _ _ _ _ fact125 fact128 Shared01.fact16 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic131 _ _ _ _ _ fact125 fact128 Shared01.fact38 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(CompactSpace (sp9)) :=
  propLogic131 _ _ _ _ _ fact125 fact128 Shared01.fact3 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact146 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic61 _ _ Shared03.fact334 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact147 : ¬(WeaklyLocallyCompactSpace (sp9)) :=
  propLogic132 _ _ _ _ _ fact125 fact128 fact146 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp9)))
private theorem fact149 : ¬(SigmaCompactSpace (sp9)) :=
  propLogic132 _ _ _ _ _ fact125 fact128 Shared01.fact53 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic135 _ _ _ _ _ _ fact125 fact128 Shared03.fact321 Shared03.fact319 Shared03.fact317 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact151 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic136 _ _ _ _ _ fact125 fact128 Shared03.fact317 Shared01.fact45 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic137 _ _ _ _ _ _ _ fact125 fact128 Shared03.fact321 Shared03.fact319 Shared03.fact317 Shared01.fact22 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact154 : SecondCountableTopology (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact426 Shared01.fact28 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact155 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic138 _ _ _ _ _ _ _ _ fact125 fact128 Shared03.fact321 fact154 Shared03.fact319 Shared03.fact317 Shared01.fact22 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic139 _ _ _ _ _ fact125 fact128 Shared03.fact313 Shared01.fact6 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic86 _ _ _ _ _ fact138 fact157 fact154 fact140 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp9)))
private theorem fact159 : T1Space (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact427 Shared01.fact34 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h342 : (ZeroDimensionalSpace (sp9)) → (SecondCountableTopology (sp9)) → (T1Space (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp9
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp9) := h1
      let : SecondCountableTopology (sp9) := h2
      let : T1Space (sp9) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)
    have h339 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic82 (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) (T1Space (sp9)) (ZeroDimensionalSpace (sp9)) fact138 fact154 fact159 h342
    exact h339
private theorem fact161 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic82 _ _ _ _ fact138 fact154 fact159 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp9)))
private theorem fact162 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic139 _ _ _ _ _ fact125 fact128 Shared03.fact441 Shared01.fact30 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact163 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic139 _ _ _ _ _ fact125 fact128 Shared03.fact442 Shared01.fact36 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact164 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic139 _ _ _ _ _ fact125 fact128 Shared03.fact433 Shared01.fact25 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact165 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact477 Shared01.fact56 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact166 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic133 _ _ _ _ _ fact125 fact128 Shared03.fact328 Shared01.fact19 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty (ℕ → ℕ) := by
  have h357 : Nonempty (ℕ → ℕ) := inferInstance
  exact h357
private theorem fact168 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h356 : Nonempty (ℕ → Bool) := condition71
  have _h358 : Nonempty (ℕ → ℕ) := condition167
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h361 : Nonempty (ℕ → Bool) := condition71
  have _h362 : Nonempty (ℕ → ℕ) := condition167
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact170 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact171 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact172 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact427 Shared01.fact34 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact173 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic33 _ _ Shared01.fact140 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact174 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic122 _ _ _ Shared01.fact97 fact173 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic117 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact176 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact330 Shared01.fact55 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact177 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared02.fact244 Shared01.fact43 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact178 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared01.fact124 fact136 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact179 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact425 Shared01.fact21 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact180 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact52 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact181 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact31 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact182 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared01.fact110 Shared01.fact50 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact183 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared02.fact204 Shared01.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact184 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact186 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact188 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic75 _ _ _ Shared01.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact189 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic76 _ _ _ Shared03.fact325 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact190 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic77 _ _ _ Shared03.fact317 Shared01.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h407 : Nonempty (ℕ → Bool) := condition71
  have _h408 : Nonempty (ℕ → ℕ) := condition167
  propLogic140 _ _ _ Shared03.fact319 Shared01.fact22 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact192 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact193 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared03.fact429 Shared01.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact194 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact195 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic114 _ _ _ Shared01.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact196 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact426 Shared01.fact28 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h421 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h418 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic82 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact179 fact196 fact172 h421
    exact h418
private theorem fact198 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact432 Shared01.fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact199 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact441 Shared01.fact30 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact200 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact442 Shared01.fact36 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact201 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact433 Shared01.fact25 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact202 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact477 Shared01.fact56 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact203 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact313 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact204 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic74 _ _ _ Shared03.fact328 Shared01.fact19 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact205 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h437 : Nonempty (ℕ → ℕ) := condition167
  have _h438 : Nonempty Bool := condition123
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h441 : Nonempty (ℕ → ℕ) := condition167
  have _h442 : Nonempty Bool := condition123
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact207 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact209 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact34 Shared03.fact188 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic113 _ _ _ fact173 Shared03.fact172 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic117 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact212 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact55 Shared03.fact190 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact213 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact43 Shared03.fact180 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact214 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact136 Shared03.fact191 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact215 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact21 Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact217 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact218 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact50 Shared03.fact181 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact219 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact44 Shared03.fact169 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact220 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact221 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact205 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact222 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact223 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact224 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic72 _ _ _ Shared01.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic94 _ _ _ Shared03.fact179 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact226 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic69 _ _ _ Shared03.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact227 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h485 : Nonempty (ℕ → ℕ) := condition167
  have _h486 : Nonempty Bool := condition123
  propLogic141 _ _ _ Shared01.fact48 Shared03.fact176 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact227 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact229 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic67 _ _ _ Shared01.fact24 Shared03.fact161 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact231 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic100 _ _ _ Shared01.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact232 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact28 Shared03.fact184 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h499 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h496 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic82 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact215 fact232 fact209 h499
    exact h496
private theorem fact234 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact35 Shared03.fact162 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact235 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact30 Shared03.fact164 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact236 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact36 Shared03.fact165 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact237 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact25 Shared03.fact163 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact56 Shared03.fact192 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact6 Shared03.fact155 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact240 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic65 _ _ _ Shared01.fact19 Shared03.fact185 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic6 _ _ Shared01.fact13 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic117 _ _ _ Shared01.fact34 fact173 (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := (ℕ → ℕ)))
private theorem fact243 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared01.fact141 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact244 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact245 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h523 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h523
private theorem fact247 : ¬(PreconnectedSpace (sp4)) :=
  have _h524 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h525 : Nonempty (ℕ → ℕ) := condition167
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact248 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h528 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h529 : Nonempty (ℕ → ℕ) := condition167
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact402 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact250 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact251 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact252 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact410 Shared01.fact55 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact254 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact443 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact256 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact435 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact257 : ¬(DiscreteTopology (sp4)) :=
  propLogic76 _ _ _ Shared02.fact403 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact258 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact259 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic74 _ _ _ Shared02.fact427 Shared01.fact44 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact260 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact261 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact262 : ¬(CompactSpace (sp4)) :=
  propLogic75 _ _ _ Shared01.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact263 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic75 _ _ _ Shared01.fact47 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact264 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic75 _ _ _ Shared01.fact53 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact265 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact266 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic77 _ _ _ Shared02.fact414 Shared01.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h568 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h568
private theorem fact268 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h569 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h570 : Nonempty (ℕ → ℕ) := condition167
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared01.fact43 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact269 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h575 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h576 : Nonempty (ℕ → ℕ) := condition167
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact438 Shared01.fact19 Shared02.fact409 Shared01.fact43 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact271 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic114 _ _ _ Shared01.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact273 : SecondCountableTopology (sp4) :=
  propLogic74 _ _ _ Shared02.fact426 Shared01.fact28 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic76 _ _ _ Shared02.fact405 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h587 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h582 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact273 fact274 h587
  exact h582
private theorem fact276 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic74 _ _ _ Shared00.fact18 Shared01.fact30 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic74 _ _ _ Shared00.fact19 Shared01.fact36 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic74 _ _ _ Shared00.fact20 Shared01.fact25 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic74 _ _ _ Shared00.fact35 Shared01.fact56 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact398 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact281 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact438 Shared01.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact282 : ¬(PreconnectedSpace (sp3)) :=
  have _h601 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h602 : Nonempty (ℕ → Bool) := condition71
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h605 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h606 : Nonempty (ℕ → Bool) := condition71
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact284 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact402 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact286 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact287 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact410 Shared03.fact330 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact288 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact289 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact443 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact291 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact435 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact292 : ¬(DiscreteTopology (sp3)) :=
  propLogic76 _ _ _ Shared02.fact403 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact293 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact294 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic74 _ _ _ Shared02.fact427 Shared02.fact204 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact295 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact296 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact297 : CompactSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact396 Shared03.fact424 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact298 : LocallyCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact417 Shared03.fact319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact299 : SigmaCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact423 Shared03.fact323 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact301 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic77 _ _ _ Shared02.fact414 Shared03.fact317 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact302 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h645 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h646 : Nonempty (ℕ → Bool) := condition71
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact244 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact303 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h651 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h652 : Nonempty (ℕ → Bool) := condition71
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact438 Shared03.fact328 Shared02.fact409 Shared02.fact244 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact306 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic114 _ _ _ Shared02.fact232 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact307 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ Shared02.fact396 Shared03.fact424 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact308 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic76 _ _ _ Shared02.fact405 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact309 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact18 Shared03.fact441 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact310 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact19 Shared03.fact442 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact311 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact20 Shared03.fact433 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact312 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact35 Shared03.fact477 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact313 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact398 Shared03.fact313 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact314 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact438 Shared03.fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact315 : ¬(PreconnectedSpace (sp7)) :=
  have _h675 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h676 : Nonempty ℕ := condition72
  propLogic75 _ _ _ Shared01.fact12 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact316 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic117 _ _ _ Shared02.fact410 Shared02.fact413 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact317 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h681 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h682 : Nonempty ℕ := condition72
  propLogic76 _ _ _ fact316 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact318 : ¬(LocallyConnectedSpace (sp7)) :=
  have _h685 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h686 : Nonempty ℕ := condition72
  propLogic76 _ _ _ Shared02.fact402 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact319 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic122 _ _ _ Shared02.fact413 Shared01.fact11 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact320 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact321 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact410 Shared03.fact409 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact322 : ¬(TotallyDisconnectedSpace (sp7)) :=
  have _h695 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h696 : Nonempty ℕ := condition72
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact323 : ¬(TotallySeparatedSpace (sp7)) :=
  have _h699 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h700 : Nonempty ℕ := condition72
  propLogic76 _ _ _ Shared02.fact443 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact324 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h703 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h704 : Nonempty ℕ := condition72
  propLogic76 _ _ _ Shared02.fact446 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact325 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h707 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h708 : Nonempty ℕ := condition72
  propLogic76 _ _ _ Shared02.fact435 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact326 : ¬(DiscreteTopology (sp7)) :=
  have _h711 : Nonempty ℕ := condition72
  propLogic98 _ _ Shared02.fact403 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact327 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  have _h714 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h715 : Nonempty ℕ := condition72
  propLogic123 _ _ _ Shared02.fact429 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact328 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  have _h718 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h719 : Nonempty ℕ := condition72
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact427 Shared03.fact341 Shared03.fact396 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact329 : ¬(ContractibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact330 : ¬(ContractibleSpace (sp7)) :=
  propLogic76 _ _ _ fact329 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic114 _ _ _ Shared01.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact332 : ¬(CompactSpace (sp7)) :=
  have _h728 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h729 : Nonempty ℕ := condition72
  propLogic75 _ _ _ Shared03.fact334 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact333 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact417 Shared03.fact382 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact334 : SigmaCompactSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact423 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact335 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic77 _ _ _ Shared02.fact424 Shared03.fact391 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact336 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic76 _ _ _ Shared02.fact414 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact337 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h740 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h741 : Nonempty ℕ := condition72
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact430 Shared03.fact396 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact338 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact339 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h746 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h747 : Nonempty ℕ := condition72
  propLogic146 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact426 Shared02.fact430 Shared03.fact396 Shared03.fact400 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact340 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact341 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h752 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h753 : Nonempty ℕ := condition72
  propLogic114 _ _ _ Shared01.fact148 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact342 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  have _h756 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h757 : Nonempty ℕ := condition72
  propLogic127 _ _ _ _ _ Shared02.fact396 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact343 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  have _h760 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h761 : Nonempty ℕ := condition72
  propLogic123 _ _ _ Shared02.fact405 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact344 : RegularSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact416 Shared01.fact147 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact345 : T1Space (sp7) :=
  propLogic1 _ _ _ Shared02.fact411 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact346 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic4 _ _ _ _ _ fact334 fact344 fact345 fact328 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp7)))
private theorem fact347 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp7)))
private theorem fact348 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact350 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact349 : SecondCountableTopology (sp7) :=
  propLogic1 _ _ _ Shared02.fact426 Shared03.fact373 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact350 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ Shared02.fact395 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact351 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem fact352 : CompletelyNormalSpace (sp7) :=
  have _h781 : Nonempty ℕ := condition72
  propLogic110 _ _ _ Shared03.fact332 fact351 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact353 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic53 _ _ _ _ fact349 fact352 fact348 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp7)))
private theorem fact354 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact398 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact355 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic1 _ _ _ Shared02.fact438 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact356 : ¬(PreconnectedSpace (sp8)) :=
  have _h789 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h790 : Nonempty ℕ := condition72
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact357 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h793 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h794 : Nonempty ℕ := condition72
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact358 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact402 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact359 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact360 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact359 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace (sp8) :=
  propLogic74 _ _ _ Shared02.fact410 Shared03.fact409 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact362 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact363 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact443 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact365 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact435 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact366 : ¬(DiscreteTopology (sp8)) :=
  propLogic76 _ _ _ Shared02.fact403 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact367 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact368 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic74 _ _ _ Shared02.fact427 Shared03.fact363 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact369 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact370 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact356 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact371 : ¬(CompactSpace (sp8)) :=
  propLogic75 _ _ _ Shared03.fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact372 : LocallyCompactSpace (sp8) :=
  propLogic74 _ _ _ Shared02.fact417 Shared03.fact382 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact373 : SigmaCompactSpace (sp8) :=
  propLogic74 _ _ _ Shared02.fact423 Shared03.fact404 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact374 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact375 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic121 _ _ _ Shared03.fact368 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact376 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h833 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h834 : Nonempty ℕ := condition72
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared03.fact396 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact377 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact376 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact378 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h839 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h840 : Nonempty ℕ := condition72
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact438 Shared03.fact400 Shared02.fact409 Shared03.fact396 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact379 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact380 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic114 _ _ _ Shared01.fact148 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact381 : SecondCountableTopology (sp8) :=
  propLogic74 _ _ _ Shared02.fact426 Shared03.fact373 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact382 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic76 _ _ _ Shared02.fact405 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h851 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h846 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact381 fact382 h851
  exact h846
private theorem fact384 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic74 _ _ _ Shared00.fact18 Shared03.fact354 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact385 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic74 _ _ _ Shared00.fact19 Shared03.fact360 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact386 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic74 _ _ _ Shared00.fact20 Shared03.fact350 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact387 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic74 _ _ _ Shared00.fact35 Shared03.fact416 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact388 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic74 _ _ _ Shared02.fact398 Shared03.fact348 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact389 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic74 _ _ _ Shared02.fact438 Shared03.fact400 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact390 : ¬(PreconnectedSpace (sp5)) :=
  have _h865 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h866 : Nonempty Bool := condition123
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact391 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h869 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h870 : Nonempty Bool := condition123
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact392 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact402 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact393 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact394 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact393 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact395 : TopologyByExample.TotallyPathDisconnectedSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact410 Shared03.fact190 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact396 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact428 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact397 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact443 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact399 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact435 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact400 : ¬(DiscreteTopology (sp5)) :=
  propLogic72 _ _ _ Shared02.fact403 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact401 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact402 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic65 _ _ _ Shared02.fact427 Shared03.fact169 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact403 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact391 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact404 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact390 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact405 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact396 Shared03.fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact406 : LocallyCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact417 Shared03.fact175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact407 : SigmaCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact423 Shared03.fact186 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact408 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic72 _ _ _ Shared02.fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact409 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic69 _ _ _ Shared03.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact410 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h909 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h910 : Nonempty Bool := condition123
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared03.fact180 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact411 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact412 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h915 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h916 : Nonempty Bool := condition123
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact438 Shared03.fact185 Shared02.fact409 Shared03.fact180 Shared00.fact13 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact413 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact414 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic95 _ _ _ Shared03.fact183 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact415 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared02.fact396 Shared03.fact153 Shared00.fact29 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact416 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic72 _ _ _ Shared02.fact405 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact417 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic65 _ _ _ Shared00.fact18 Shared03.fact164 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact418 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared00.fact19 Shared03.fact165 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact419 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared00.fact20 Shared03.fact163 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact420 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared00.fact35 Shared03.fact192 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact421 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact398 Shared03.fact155 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact422 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact438 Shared03.fact185 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty TopologyByExample.MetricFan := by
  have h940 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h940
private theorem fact424 : ¬(PreconnectedSpace (sp0)) :=
  have _h939 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h941 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic94 _ _ _ Shared02.fact118 («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact425 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h944 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h945 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ fact316 («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact426 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h948 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h949 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ Shared02.fact402 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic113 _ _ _ Shared02.fact413 Shared02.fact145 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact427 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact429 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact410 Shared02.fact147 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact430 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h958 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h959 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ Shared02.fact428 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact431 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h962 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h963 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ Shared02.fact443 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h966 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h967 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ Shared02.fact446 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h970 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h971 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic72 _ _ _ Shared02.fact435 («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact434 : ¬(DiscreteTopology (sp0)) :=
  have _h974 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic98 _ _ Shared02.fact403 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact435 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h977 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h978 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic100 _ _ _ Shared02.fact429 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  have _h981 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h982 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact427 Shared02.fact108 Shared02.fact139 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : ¬(ContractibleSpace (sp0)) :=
  propLogic72 _ _ _ fact329 («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic95 _ _ _ Shared02.fact131 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact439 : ¬(CompactSpace (sp0)) :=
  have _h989 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h990 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic94 _ _ _ Shared02.fact111 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact440 : ¬(LocallyCompactSpace (sp0)) :=
  have _h993 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h994 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic95 _ _ _ Shared02.fact105 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact441 : SigmaCompactSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact423 Shared02.fact144 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact442 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact424 Shared02.fact137 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic72 _ _ _ Shared02.fact414 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact444 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1003 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1004 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic148 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact430 Shared02.fact139 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact446 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h1009 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1010 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact426 Shared02.fact430 Shared02.fact139 Shared02.fact143 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact447 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact448 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h1015 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1016 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic95 _ _ _ Shared02.fact142 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact449 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h1019 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1020 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic150 _ _ _ _ _ Shared02.fact396 Shared00.fact29 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact450 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h1023 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1024 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic100 _ _ _ Shared02.fact405 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact451 : RegularSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact416 Shared02.fact141 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact452 : T1Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact411 Shared02.fact128 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact453 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic4 _ _ _ _ _ fact441 fact451 fact452 fact436 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact454 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp0)))
private theorem fact455 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic67 _ _ _ Shared00.fact20 Shared02.fact119 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : NormalSpace (sp0) :=
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact396 Shared02.fact416 Shared02.fact426 Shared02.fact122 Shared02.fact121 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact457 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic17 _ _ _ fact456 fact454 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp0)))
private theorem fact458 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact398 Shared02.fact114 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact459 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact438 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact460 : ¬(PreconnectedSpace (sp1)) :=
  have _h1045 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1046 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact461 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1049 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition246
  have _h1050 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic104 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact462 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact402 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact464 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact463 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact465 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact410 Shared02.fact147 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact466 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact428 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact467 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact443 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact469 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact435 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact470 : ¬(DiscreteTopology (sp1)) :=
  propLogic72 _ _ _ Shared02.fact403 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact471 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact472 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic65 _ _ _ Shared02.fact427 Shared02.fact132 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact473 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact461 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact474 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact475 : ¬(CompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact476 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact477 : SigmaCompactSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact423 Shared02.fact144 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact478 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact479 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic69 _ _ _ Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact480 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1089 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := condition267
  have _h1090 : Nonempty TopologyByExample.MetricFan := condition423
  propLogic128 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact409 Shared02.fact139 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact481 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact480 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact482 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic151 _ _ _ _ _ _ _ Shared02.fact426 Shared02.fact126 Shared02.fact112 Shared02.fact124 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact483 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact484 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic95 _ _ _ Shared02.fact142 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact485 : SecondCountableTopology (sp1) :=
  propLogic65 _ _ _ Shared02.fact426 Shared02.fact126 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact486 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic72 _ _ _ Shared02.fact405 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1105 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1100 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact485 fact486 h1105
  exact h1100
private theorem fact488 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic65 _ _ _ Shared00.fact18 Shared02.fact123 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact489 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic65 _ _ _ Shared00.fact19 Shared02.fact130 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact490 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic65 _ _ _ Shared00.fact20 Shared02.fact119 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact491 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic65 _ _ _ Shared00.fact35 Shared02.fact149 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact492 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact398 Shared02.fact114 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact493 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact438 Shared02.fact143 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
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
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact74, fact75, fact76, fact77, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact78, fact87, fact88, fact89, fact91, fact92, fact93, fact94, fact96, fact97, fact101, fact102, fact103, fact107, fact106, fact109, fact111, fact113, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact78) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact107) (dec_false fact106) (dec_true fact109) (dec_true fact111) (dec_true fact113) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact117, fact118⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact0, fact2, fact6, fact8, fact119, fact12, fact14, fact16, fact19, fact24, fact26, fact28, fact22, fact39, fact46, fact30, fact90, fact45, fact47, fact37, fact98, fact120, fact100, fact121, fact60, fact62, fact105, fact108, fact110, fact112, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact0) (dec_false fact2) (dec_false fact6) (dec_false fact8) (dec_false fact119) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact22) (dec_false fact39) (dec_true fact46) (dec_true fact30) (dec_true fact90) (dec_true fact45) (dec_false fact47) (dec_false fact37) (dec_false fact98) (dec_false fact120) (dec_false fact100) (dec_false fact121) (dec_false fact60) (dec_false fact62) (dec_false fact105) (dec_true fact108) (dec_true fact110) (dec_true fact112) (dec_true fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact55, fact69⟩, realises121⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact148, fact149, fact150, fact151, fact152, fact153, fact155, fact156, fact158, fact160, fact161, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_true fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact157, fact166⟩, realises159⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact168, fact169, fact170, fact171, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact197, fact198, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact175) (dec_true fact176) (dec_true fact177) (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_true fact201) (dec_true fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact203, fact204⟩, realises177⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact205, fact206, fact207, fact208, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact239, fact240⟩, realises179⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared01.fact13, Shared01.fact15, Shared01.fact48, fact241, fact242, Shared01.fact55, Shared01.fact43, fact136, Shared01.fact21, Shared01.fact52, Shared01.fact31, Shared01.fact50, Shared01.fact44, Shared01.fact16, Shared01.fact38, Shared01.fact3, Shared01.fact47, Shared01.fact53, Shared01.fact22, Shared01.fact45, fact243, fact245, Shared01.fact24, fact244, Shared01.fact51, Shared01.fact46, Shared01.fact35, Shared01.fact30, Shared01.fact36, Shared01.fact25, Shared01.fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared01.fact13) (dec_false Shared01.fact15) (dec_false Shared01.fact48) (dec_false fact241) (dec_false fact242) (dec_true Shared01.fact55) (dec_true Shared01.fact43) (dec_true fact136) (dec_true Shared01.fact21) (dec_false Shared01.fact52) (dec_false Shared01.fact31) (dec_true Shared01.fact50) (dec_true Shared01.fact44) (dec_false Shared01.fact16) (dec_false Shared01.fact38) (dec_false Shared01.fact3) (dec_false Shared01.fact47) (dec_false Shared01.fact53) (dec_true Shared01.fact22) (dec_false Shared01.fact45) (dec_true fact243) (dec_true fact245) (dec_true Shared01.fact24) (dec_true fact244) (dec_false Shared01.fact51) (dec_true Shared01.fact46) (dec_true Shared01.fact35) (dec_true Shared01.fact30) (dec_true Shared01.fact36) (dec_true Shared01.fact25) (dec_true Shared01.fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared01.fact6, Shared01.fact19⟩, realises186⟩
-- 0000010000001000000000000001111: sum(arcless-hereditarily-decomposable-continuum, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) := ⟨fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact268, fact269, fact270, fact271, fact272, fact275, fact274, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  Core.mk_realises 2013270048 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact275) (dec_false fact274) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact280, fact281⟩, realises193⟩
-- 0000010000001001110000000001111: sum(arcless-hereditarily-decomposable-continuum, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) := ⟨fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  Core.mk_realises 2013499424 (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), inferInstance, ⟨fact313, fact314⟩, realises194⟩
-- 0000010000001000110000000001111: product(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) := ⟨fact315, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact346, fact347, fact348, fact353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  Core.mk_realises 2013466656 (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_true fact353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), inferInstance, ⟨fact354, fact355⟩, realises195⟩
-- 0000010000001000110100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) := ⟨fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact383, fact382, fact384, fact385, fact386, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  Core.mk_realises 2013990944 (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact382) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), inferInstance, ⟨fact388, fact389⟩, realises196⟩
-- 0000010000001001110100000001111: sum(arcless-hereditarily-decomposable-continuum, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) := ⟨fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  Core.mk_realises 2014023712 (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact421, fact422⟩, realises198⟩
-- 0000010000001000010000000001111: product(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact453, fact454, fact455, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  Core.mk_realises 2013401120 (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact458, fact459⟩, realises201⟩
-- 0000010000001000010100000001111: sum(arcless-hereditarily-decomposable-continuum, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact487, fact486, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  Core.mk_realises 2013925408 (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact487) (dec_false fact486) (dec_true fact488) (dec_true fact489) (dec_true fact490) (dec_true fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact492, fact493⟩, realises202⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
