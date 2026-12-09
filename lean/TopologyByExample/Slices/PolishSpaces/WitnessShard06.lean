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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private theorem fact0 : PreconnectedSpace (sp0) :=
  propLogic13 _ _ _ Shared02.fact49 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic13 _ _ _ Shared02.fact48 Shared02.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h6 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h7 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact52 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic110 _ _ _ Shared02.fact58 Shared02.fact332 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h14 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h15 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact66 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h18 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h19 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact73 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h22 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h23 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact74 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h26 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h27 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact75 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h30 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h31 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic68 _ _ _ Shared02.fact69 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp0)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic80 _ _ Shared02.fact53 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h38 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared02.fact67 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h41 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h42 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact46 Shared02.fact57 Shared02.fact59 Shared02.fact351 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(ContractibleSpace (sp0)) :=
  propLogic68 _ _ _ Shared02.fact50 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic111 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(CompactSpace (sp0)) :=
  have _h49 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact319 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(LocallyCompactSpace (sp0)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h54 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact344 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(SigmaCompactSpace (sp0)) :=
  have _h57 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact318 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ Shared02.fact65 Shared02.fact346 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic68 _ _ _ Shared02.fact59 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h66 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h67 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ Shared02.fact353 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ fact20 fact18 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact23 : SecondCountableTopology (sp0) :=
  propLogic13 _ _ _ Shared02.fact71 Shared02.fact334 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic13 _ _ _ Shared02.fact45 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : BaireSpace (sp0) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic76 _ _ _ _ _ fact0 fact23 fact25 fact21 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h83 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h84 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared02.fact68 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h87 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h88 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic115 _ _ _ _ _ Shared02.fact47 Shared02.fact64 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h91 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h92 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic110 _ _ _ Shared02.fact66 Shared02.fact347 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h95 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h96 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact339 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h99 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h100 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact338 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h103 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h104 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact336 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h107 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h108 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact335 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic13 _ _ _ Shared02.fact72 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : T1Space (sp2) :=
  propLogic67 _ _ _ Shared00.fact214 Shared03.fact210 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact37 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic153 _ _ _ Shared00.fact211 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact38 : ¬(DiscreteTopology (sp2)) :=
  propLogic66 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact39 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact40 : ¬(PreconnectedSpace (sp2)) :=
  propLogic202 _ _ _ _ fact36 fact37 fact39 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact42 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic68 _ _ _ Shared00.fact216 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact43 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact191 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact44 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ _ fact36 fact43 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact46 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact47 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact227 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact196 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact51 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact192 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact52 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact53 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact54 : CompactSpace (sp2) :=
  propLogic67 _ _ _ Shared00.fact182 Shared02.fact83 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact55 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared00.fact212 Shared02.fact110 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact56 : SigmaCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared00.fact222 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact57 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact181 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact211 Shared03.fact157 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact191 Shared03.fact143 Shared00.fact209 Shared00.fact203 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic113 _ _ _ Shared03.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact63 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared00.fact182 Shared02.fact83 Shared02.fact108 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic66 _ _ _ Shared02.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact66 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact152 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact67 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact148 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact68 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic67 _ _ _ Shared00.fact194 Shared03.fact128 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact70 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ Shared00.fact221 Shared03.fact204 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact71 : ¬(PreconnectedSpace (sp1)) :=
  have _h183 : Nonempty (ℕ → unitInterval) := inferInstance
  have h185 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h185
  have h187 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h187
  have h186 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h187
    exact (inferInstance))
  let : Nonempty ℕ := h186
  have _h184 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h190 : Nonempty (ℕ → unitInterval) := inferInstance
  have h192 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h192
  have h194 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h194
  have h193 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h194
    exact (inferInstance))
  let : Nonempty ℕ := h193
  have _h191 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact73 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic148 _ _ _ Shared01.fact186 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact74 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact75 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic147 _ _ _ Shared02.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact75 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact191 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact78 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact79 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact196 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(DiscreteTopology (sp1)) :=
  propLogic147 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact83 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact192 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact84 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact85 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact86 : ¬(CompactSpace (sp1)) :=
  propLogic148 _ _ _ Shared01.fact137 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact87 : LocallyCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared02.fact110 Shared01.fact183 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact88 : SigmaCompactSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact179 Shared01.fact205 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact89 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact181 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact90 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic175 _ _ _ Shared03.fact164 Shared01.fact176 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h233 : Nonempty (ℕ → unitInterval) := inferInstance
  have h235 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h235
  have h237 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h237
  have h236 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h237
    exact (inferInstance))
  let : Nonempty ℕ := h236
  have _h234 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic203 _ _ _ Shared03.fact171 Shared01.fact186 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact93 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic32 _ _ _ Shared02.fact91 Shared01.fact165 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact95 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic170 _ _ _ Shared03.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact96 : SecondCountableTopology (sp1) :=
  propLogic146 _ _ _ Shared03.fact143 Shared01.fact200 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact97 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic147 _ _ _ Shared02.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h252 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h247 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact96 fact97 h252
  exact h247
private theorem fact99 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact100 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact152 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact101 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact148 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact102 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic147 _ _ _ Shared03.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact128 Shared01.fact141 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact104 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic146 _ _ _ Shared03.fact204 Shared01.fact203 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact105 : ¬(PreconnectedSpace (sp3)) :=
  have _h266 : Nonempty (ℕ → Bool) := inferInstance
  have _h267 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact106 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h270 : Nonempty (ℕ → Bool) := inferInstance
  have _h271 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact107 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact108 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact109 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact110 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact191 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact112 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact113 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact114 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact115 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact116 : ¬(DiscreteTopology (sp3)) :=
  propLogic68 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact192 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact118 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact119 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact120 : CompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact176 Shared02.fact83 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact121 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact247 Shared02.fact110 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact122 : SigmaCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact260 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact123 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact124 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic101 _ _ _ Shared02.fact236 Shared03.fact164 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h310 : Nonempty (ℕ → Bool) := inferInstance
  have _h311 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic119 _ _ _ Shared02.fact251 Shared03.fact171 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact127 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic13 _ _ _ Shared02.fact388 Shared02.fact91 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact129 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic111 _ _ _ Shared01.fact196 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact130 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared02.fact176 Shared02.fact83 Shared02.fact108 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact131 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic66 _ _ _ Shared02.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact132 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact133 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact152 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact134 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact148 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact135 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact136 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact181 Shared03.fact128 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact137 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact202 Shared03.fact204 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact138 : ¬(PreconnectedSpace (sp5)) :=
  have h339 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h339
  have _h338 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h339
    exact (inferInstance))
  have _h340 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact139 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h344
  have _h343 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h344
    exact (inferInstance))
  have _h345 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact140 : LocallyConnectedSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact25 Shared03.fact171 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact141 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact138 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact142 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact143 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact191 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact145 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact146 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact148 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact196 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact149 : ¬(DiscreteTopology (sp5)) :=
  propLogic66 _ _ _ Shared03.fact157 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact150 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact192 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact151 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact152 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact153 : ¬(CompactSpace (sp5)) :=
  propLogic68 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact154 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact26 Shared02.fact110 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact155 : SigmaCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact38 Shared03.fact179 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact156 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic68 _ _ _ Shared02.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact157 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic153 _ _ _ Shared02.fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact158 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h385 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h385
  have _h384 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h385
    exact (inferInstance))
  have _h386 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic178 _ _ _ _ _ Shared02.fact32 Shared03.fact217 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic13 _ _ _ Shared02.fact14 Shared02.fact91 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic111 _ _ _ Shared02.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact163 : SecondCountableTopology (sp5) :=
  propLogic67 _ _ _ Shared02.fact36 Shared03.fact143 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic66 _ _ _ Shared02.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h401 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h396 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact163 fact164 h401
  exact h396
private theorem fact166 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact167 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact152 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact168 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact148 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact169 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact170 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact6 Shared03.fact128 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact171 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact37 Shared03.fact204 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact172 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic3 _ _ _ Shared03.fact210 Shared03.fact191 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact173 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic5 _ _ Shared02.fact105 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact174 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact175 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic36 _ _ _ fact175 Shared02.fact131 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact177 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact178 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact179 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact180 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact181 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact182 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact183 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact184 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic26 _ _ _ fact179 fact183 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic24 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact187 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic30 _ _ _ fact178 fact183 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact188 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic5 _ _ fact187 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact189 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact190 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact191 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact192 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic25 _ _ _ _ _ fact189 fact191 fact190 fact182 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic23 _ _ _ fact179 fact183 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact194 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact195 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact196 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact197 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact198 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact199 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact200 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic13 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact201 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact202 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact203 : BaireSpace TopologyByExample.HawaiianEarring :=
  propLogic13 _ _ _ fact202 fact198 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact204 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h462 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  propLogic5 _ _ fact196 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact205 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  propLogic35 _ _ _ _ _ fact191 fact203 fact201 fact204 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact206 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact207 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic28 _ _ _ _ fact178 fact206 fact204 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact210 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact211 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic21 _ _ _ fact202 fact210 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic76 _ _ _ _ _ fact178 fact211 fact203 fact208 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact213 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact214 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact215 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact216 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic20 _ _ _ _ _ fact201 fact198 fact206 fact195 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact217 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact218 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic22 _ _ _ _ fact217 fact211 fact198 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact219 : PerfectlyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact220 : CompletelyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact221 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic19 _ _ _ _ fact211 fact220 fact218 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact222 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic13 _ _ _ fact190 fact199 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact223 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact224 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic53 _ _ _ Shared01.fact104 Shared01.fact119 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact226 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact227 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic36 _ _ _ fact226 Shared01.fact119 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact228 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared01.fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact229 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h504 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic21 _ _ _ Shared01.fact113 Shared01.fact114 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact232 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic76 _ _ _ _ _ Shared01.fact113 Shared01.fact132 Shared01.fact109 fact230 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact234 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact235 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact236 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h518 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * - 
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h517 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic0 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact234 h518
    exact h517
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ _ Shared01.fact132 fact237 Shared01.fact115 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact239 : ¬(PreconnectedSpace (sp4)) :=
  have _h521 : Nonempty (ℕ → ℕ) := inferInstance
  have h524 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h524
  have h523 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h523
  have _h522 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact240 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h527 : Nonempty (ℕ → ℕ) := inferInstance
  have h530 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h530
  have h529 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h529
  have _h528 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact241 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic63 _ _ _ Shared02.fact463 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact242 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact243 : T1Space (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact312 Shared02.fact312 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact244 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact243 fact243 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact245 : T1Space (sp4) :=
  propLogic60 _ _ _ Shared01.fact33 fact244 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact314 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact246 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ fact247 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact249 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact250 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact313 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact251 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact250 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact252 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ fact251 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact253 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact315 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact254 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact253 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic59 _ _ _ fact254 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact256 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact317 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact257 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact256 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic59 _ _ _ fact257 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact259 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ Shared02.fact467 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact260 : ¬(DiscreteTopology (sp4)) :=
  propLogic63 _ _ _ Shared02.fact448 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact261 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact303 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem fact262 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact261 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact263 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic59 _ _ _ fact262 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact264 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact294 Shared02.fact294 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem fact265 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact264 fact264 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact266 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic60 _ _ _ Shared01.fact43 fact265 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact267 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact268 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact269 : ¬(CompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared02.fact432 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact270 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact271 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared02.fact473 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact272 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact302 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact273 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact272 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact274 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic59 _ _ _ fact273 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact275 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic54 _ _ Shared02.fact296 Shared02.fact296 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact276 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic207 _ _ fact275 fact275 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact277 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic81 _ _ _ Shared01.fact44 fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact278 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact300 Shared02.fact300 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact279 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact278 fact278 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h611 : Nonempty (ℕ → ℕ) := inferInstance
  have h614 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h614
  have h613 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h613
  have _h612 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic131 _ _ _ Shared02.fact463 fact279 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact282 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact283 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic208 _ _ fact282 fact282 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact284 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic62 _ _ _ Shared02.fact441 fact283 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact286 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic82 _ _ _ Shared01.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact277 Shared02.fact277 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact287 fact287 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact289 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact435 fact288 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact290 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact287 Shared02.fact287 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem fact291 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact290 fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact292 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic60 _ _ _ Shared01.fact34 fact291 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h639 : (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) → (TopologyByExample.EmbeddableInRealLine (sp4)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (¬(LocallyCompactSpace (sp4))) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp4
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) := h1
      let : TopologyByExample.EmbeddableInRealLine (sp4) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h626 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic209 (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (LocallyCompactSpace (sp4)) fact289 fact292 fact284 fact270 h639
    exact h626
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact289 Shared02.fact289 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem fact295 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact294 fact294 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact296 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact455 fact295 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact297 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact293 Shared02.fact293 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact298 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact297 fact297 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact299 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact456 fact298 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact300 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact288 Shared02.fact288 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact301 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact300 fact300 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact302 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact444 fact301 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact303 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact316 Shared02.fact316 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact303 fact303 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact305 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact488 fact304 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact306 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact308 Shared02.fact308 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact307 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact306 fact306 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact308 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact438 fact307 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact309 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h671 : Nonempty (ℕ → Bool) := inferInstance
  have h673 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h673
  have _h672 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h673
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h676 : Nonempty (ℕ → Bool) := inferInstance
  have h678 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h678
  have _h677 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h678
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact309 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact312 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact313 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact379 Shared03.fact73 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact314 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact200 Shared03.fact63 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact315 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared00.fact65 Shared03.fact74 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact316 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact221 Shared03.fact76 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic63 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact318 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic63 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared00.fact53 Shared03.fact64 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact320 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact408 Shared03.fact54 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact321 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact322 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic5 _ _ fact309 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic63 _ _ _ Shared02.fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact324 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h707 : Nonempty (ℕ → Bool) := inferInstance
  have h709 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h709
  have _h708 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h709
    exact (inferInstance))
  propLogic131 _ _ _ Shared02.fact251 Shared03.fact60 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact327 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic82 _ _ _ Shared01.fact196 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h718 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h717 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic185 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared02.fact176 Shared03.fact40 Shared02.fact428 Shared03.fact41 h718
    exact h717
private theorem fact329 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact210 Shared03.fact49 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact330 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact402 Shared03.fact51 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact331 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact406 Shared03.fact52 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact332 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact211 Shared03.fact50 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact333 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared02.fact430 Shared03.fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact334 : ¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h731 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h731
  have _h730 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h733 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h733
  have _h732 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact335 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h737 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h737
  have _h736 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h739 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h739
  have _h738 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic3 _ _ _ fact244 fact247 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact338 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact306 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact339 : ¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact338 («conditional_rule.sum-scattered» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact340 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact292 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact341 : ¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact340 («conditional_rule.sum-discrete» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact342 : ¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact343 : ¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact344 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic51 _ _ Shared02.fact280 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact345 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic206 _ _ fact344 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact346 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact298 Shared02.fact298 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact347 : LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact346 fact346 («conditional_rule.sum-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact348 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic204 _ _ Shared02.fact310 Shared02.fact310 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact349 : SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ fact348 fact348 («conditional_rule.sum-sigma-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact350 : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic210 _ _ _ _ _ fact279 fact291 fact283 fact276 (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h4 := h4))
private theorem fact351 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic211 _ _ _ _ fact291 fact350 fact251 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h3 := h3))
private theorem fact352 : TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact353 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic55 _ _ Shared02.fact305 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact354 : ¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic212 _ _ fact353 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h780 : (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      intro h1 h2 h3
      let : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h1
      let : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h2
      exact («conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-linearly-orderable» (X := X) (h3 := h3) : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)
    have h779 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic213 (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) fact291 fact350 fact251 h780
    exact h779
private theorem fact356 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic6 _ _ Shared03.fact44 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact357 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact0) (dec_true fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact24, fact35⟩, realises2⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact40, fact41, fact42, fact44, fact46, fact43, fact47, fact48, fact49, fact50, fact38, fact51, fact45, fact52, fact53, fact54, fact55, fact56, fact57, fact37, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact43) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact38) (dec_false fact51) (dec_false fact45) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_false fact57) (dec_true fact37) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact69, fact70⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact71, fact72, fact73, fact74, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact75, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact98, fact97, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact75) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact103, fact104⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact109, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact109) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact136, fact137⟩, realises38⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact138, fact139, fact140, fact141, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact142, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact165, fact164, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact142) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact170, fact171⟩, realises43⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨Shared03.fact137, Shared03.fact186, Shared03.fact171, fact172, fact173, Shared03.fact191, Shared03.fact217, Shared03.fact221, Shared03.fact227, Shared03.fact196, Shared03.fact157, Shared03.fact192, Shared02.fact105, Shared03.fact180, fact174, Shared02.fact83, Shared02.fact110, Shared03.fact179, Shared03.fact181, Shared03.fact164, Shared03.fact163, Shared03.fact162, Shared02.fact91, fact176, Shared03.fact194, Shared02.fact108, Shared02.fact104, Shared03.fact153, Shared03.fact152, Shared03.fact148, Shared03.fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true Shared03.fact137) (dec_true Shared03.fact186) (dec_true Shared03.fact171) (dec_false fact172) (dec_false fact173) (dec_false Shared03.fact191) (dec_false Shared03.fact217) (dec_false Shared03.fact221) (dec_false Shared03.fact227) (dec_false Shared03.fact196) (dec_false Shared03.fact157) (dec_false Shared03.fact192) (dec_false Shared02.fact105) (dec_true Shared03.fact180) (dec_true fact174) (dec_true Shared02.fact83) (dec_true Shared02.fact110) (dec_true Shared03.fact179) (dec_false Shared03.fact181) (dec_false Shared03.fact164) (dec_true Shared03.fact163) (dec_true Shared03.fact162) (dec_true Shared02.fact91) (dec_false fact176) (dec_false Shared03.fact194) (dec_false Shared02.fact108) (dec_false Shared02.fact104) (dec_false Shared03.fact153) (dec_false Shared03.fact152) (dec_false Shared03.fact148) (dec_false Shared03.fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨Shared03.fact128, Shared03.fact204⟩, realises46⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact178, fact177, fact181, fact184, fact185, fact186, fact187, fact188, fact192, fact193, fact183, fact194, fact195, fact196, fact197, fact189, fact200, fact201, fact205, fact207, fact208, fact209, fact212, fact213, fact214, fact182, fact215, fact216, fact217, fact218, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact178) (dec_true fact177) (dec_true fact181) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact192) (dec_false fact193) (dec_false fact183) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact189) (dec_true fact200) (dec_true fact201) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact182) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact222, fact223⟩, realises120⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared01.fact113, Shared01.fact112, Shared01.fact125, fact224, fact225, Shared01.fact128, Shared01.fact134, Shared01.fact135, Shared01.fact136, Shared01.fact131, fact227, Shared01.fact129, fact228, fact229, Shared01.fact116, Shared01.fact110, Shared01.fact123, Shared01.fact126, Shared01.fact127, Shared01.fact120, fact230, fact231, fact232, fact233, Shared01.fact130, fact234, Shared01.fact114, fact235, fact236, Shared01.fact115, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared01.fact113) (dec_true Shared01.fact112) (dec_true Shared01.fact125) (dec_false fact224) (dec_false fact225) (dec_false Shared01.fact128) (dec_false Shared01.fact134) (dec_false Shared01.fact135) (dec_false Shared01.fact136) (dec_false Shared01.fact131) (dec_false fact227) (dec_false Shared01.fact129) (dec_true fact228) (dec_true fact229) (dec_false Shared01.fact116) (dec_false Shared01.fact110) (dec_true Shared01.fact123) (dec_true Shared01.fact126) (dec_false Shared01.fact127) (dec_false Shared01.fact120) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false Shared01.fact130) (dec_true fact234) (dec_true Shared01.fact114) (dec_true fact235) (dec_true fact236) (dec_true Shared01.fact115) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared01.fact111, Shared01.fact133⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact239, fact240, fact241, fact242, fact249, fact248, fact252, fact255, fact258, fact259, fact260, fact263, fact266, fact267, fact268, fact269, fact270, fact271, fact274, fact277, fact280, fact281, fact284, fact285, fact286, fact293, fact292, fact296, fact299, fact302, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact249) (dec_false fact248) (dec_false fact252) (dec_false fact255) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact263) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact274) (dec_false fact277) (dec_false fact280) (dec_false fact281) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_true fact293) (dec_true fact292) (dec_true fact296) (dec_true fact299) (dec_true fact302) (dec_true fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact289, fact308⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact309, fact310, Shared01.fact359, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, Shared01.fact350, Shared01.fact358, Shared01.fact362, fact323, Shared01.fact355, fact324, fact325, Shared01.fact352, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact309) (dec_false fact310) (dec_false Shared01.fact359) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_true Shared01.fact350) (dec_true Shared01.fact358) (dec_true Shared01.fact362) (dec_false fact323) (dec_true Shared01.fact355) (dec_false fact324) (dec_false fact325) (dec_true Shared01.fact352) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨Shared01.fact351, Shared01.fact360⟩, realises181⟩
-- 0010000000001000110011110111111: four-real-lines
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) := ⟨fact334, fact335, fact279, fact336, fact337, fact247, fact251, fact254, fact257, fact339, fact341, fact262, fact265, fact342, fact343, fact345, fact347, fact349, fact273, fact276, fact350, fact352, fact283, fact351, fact354, fact355, fact291, fact295, fact298, fact301, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact334) (dec_false fact335) (dec_true fact279) (dec_false fact336) (dec_false fact337) (dec_false fact247) (dec_false fact251) (dec_false fact254) (dec_false fact257) (dec_false fact339) (dec_false fact341) (dec_false fact262) (dec_true fact265) (dec_false fact342) (dec_false fact343) (dec_false fact345) (dec_true fact347) (dec_true fact349) (dec_false fact273) (dec_false fact276) (dec_true fact350) (dec_true fact352) (dec_true fact283) (dec_true fact351) (dec_false fact354) (dec_true fact355) (dec_true fact291) (dec_true fact295) (dec_true fact298) (dec_true fact301) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), inferInstance, ⟨fact288, fact307⟩, realises182⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact44, Shared03.fact45, Shared03.fact60, fact356, fact357, Shared03.fact73, Shared03.fact63, Shared03.fact74, Shared03.fact76, Shared03.fact55, Shared03.fact36, Shared03.fact64, Shared03.fact54, Shared03.fact46, Shared03.fact53, Shared03.fact40, Shared03.fact59, Shared03.fact69, Shared03.fact62, Shared03.fact56, Shared03.fact58, Shared03.fact39, Shared03.fact48, Shared03.fact33, Shared03.fact66, Shared03.fact41, Shared03.fact49, Shared03.fact51, Shared03.fact52, Shared03.fact50, Shared03.fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact44) (dec_false Shared03.fact45) (dec_true Shared03.fact60) (dec_false fact356) (dec_false fact357) (dec_true Shared03.fact73) (dec_true Shared03.fact63) (dec_true Shared03.fact74) (dec_true Shared03.fact76) (dec_true Shared03.fact55) (dec_true Shared03.fact36) (dec_true Shared03.fact64) (dec_true Shared03.fact54) (dec_false Shared03.fact46) (dec_false Shared03.fact53) (dec_true Shared03.fact40) (dec_true Shared03.fact59) (dec_true Shared03.fact69) (dec_false Shared03.fact62) (dec_true Shared03.fact56) (dec_true Shared03.fact58) (dec_true Shared03.fact39) (dec_true Shared03.fact48) (dec_true Shared03.fact33) (dec_false Shared03.fact66) (dec_true Shared03.fact41) (dec_true Shared03.fact49) (dec_true Shared03.fact51) (dec_true Shared03.fact52) (dec_true Shared03.fact50) (dec_true Shared03.fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact37, Shared03.fact68⟩, realises188⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
