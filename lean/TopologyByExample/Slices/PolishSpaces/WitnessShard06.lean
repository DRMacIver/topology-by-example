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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
  propLogic1 _ _ _ Shared03.fact39 Shared00.fact149 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact38 Shared00.fact148 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h6 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h7 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact42 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic51 _ _ _ Shared03.fact48 Shared00.fact156 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h14 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h15 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact56 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h18 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h19 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact63 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h22 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h23 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact64 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h26 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h27 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact65 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h30 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h31 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared03.fact59 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp0)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic52 _ _ Shared03.fact43 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h37 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h38 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared03.fact57 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h41 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h42 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic54 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact36 Shared03.fact47 Shared03.fact49 Shared00.fact177 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ¬(ContractibleSpace (sp0)) :=
  propLogic50 _ _ _ Shared03.fact40 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic53 _ _ _ Shared03.fact44 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(CompactSpace (sp0)) :=
  have _h49 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic56 _ _ _ Shared00.fact143 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(LocallyCompactSpace (sp0)) :=
  have _h53 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h54 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact170 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(SigmaCompactSpace (sp0)) :=
  have _h57 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic56 _ _ _ Shared00.fact142 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ Shared03.fact55 Shared00.fact172 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic50 _ _ _ Shared03.fact49 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared03.fact46 Shared00.fact176 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic58 _ _ _ _ fact20 fact16 fact18 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact23 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared03.fact61 Shared00.fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact35 Shared00.fact140 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : BaireSpace (sp0) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic23 _ _ _ _ _ fact0 fact23 fact25 fact21 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h81 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h82 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic53 _ _ _ Shared03.fact58 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h85 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h86 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic59 _ _ _ _ _ Shared03.fact37 Shared03.fact54 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h89 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h90 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ Shared03.fact56 Shared00.fact173 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h93 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h94 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact163 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h97 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h98 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact162 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h101 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h102 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact160 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h105 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h106 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared00.fact159 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact62 Shared00.fact151 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : T1Space (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact75 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact37 : T1Space (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact171 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact38 : T1Space (sp2) :=
  propLogic74 _ _ _ fact36 fact37 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact39 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact40 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic180 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact41 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic181 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact42 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic129 _ _ _ fact41 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact43 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact44 : ¬(DiscreteTopology (sp2)) :=
  propLogic56 _ _ _ fact43 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact45 : ¬(Subsingleton (sp2)) :=
  propLogic8 _ _ fact44 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact46 : ¬(PreconnectedSpace (sp2)) :=
  propLogic196 _ _ _ _ fact38 fact42 fact45 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact47 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact48 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact39 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact49 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared02.fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact50 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic30 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact51 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic50 _ _ _ fact50 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact52 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact189 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ fact52 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact54 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic20 _ _ _ fact38 fact53 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact56 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic56 _ _ _ fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact57 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact56 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact58 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact59 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic56 _ _ _ fact58 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact60 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact190 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact61 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic56 _ _ _ fact60 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact62 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact192 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ fact62 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact64 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic56 _ _ _ fact64 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact66 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact52 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact67 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic56 _ _ _ fact66 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact68 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact69 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact70 : CompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact71 : CompactSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact151 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact72 : CompactSpace (sp2) :=
  propLogic74 _ _ _ fact70 fact71 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact73 : RegularSpace (OnePoint (ℕ)) :=
  propLogic173 _ _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact74 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact75 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact76 : RegularSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact154 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact77 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic64 _ _ Shared01.fact151 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact78 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
private theorem fact79 : LocallyCompactSpace (sp2) :=
  propLogic74 _ _ _ fact75 fact78 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact80 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact81 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic64 _ _ Shared01.fact151 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact82 : SigmaCompactSpace (sp2) :=
  propLogic74 _ _ _ fact80 fact81 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact83 : T2Space (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact170 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact157 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact85 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact86 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact87 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ _ _ _ fact83 fact85 fact81 fact86 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact88 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic56 _ _ _ fact87 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact89 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic130 _ _ _ _ _ _ _ _ _ _ _ _ _ fact41 fact43 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact90 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact91 : Countable (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact40 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h222 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h221 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic151 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact40 Shared02.fact33 h222
    exact h221
private theorem fact93 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic126 _ _ Shared02.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h225 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h220 : FirstCountableTopology (OnePoint (ℕ)) := propLogic36 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact92 fact93 h225
    exact h220
private theorem fact95 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact96 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact185 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact97 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic169 _ _ _ _ _ _ _ fact95 fact96 fact39 fact49 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact98 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic55 _ _ _ fact99 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact101 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact102 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ fact70 fact71 fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact103 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic56 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact105 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact153 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact106 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact107 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact108 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact109 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ _ _ fact96 fact107 fact108 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact110 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic18 _ _ _ _ fact96 fact76 fact109 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact111 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic56 _ _ _ fact111 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact113 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ fact110 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact114 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ fact109 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact115 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic56 _ _ _ fact108 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact116 : T2Space (OnePoint (ℕ)) :=
  propLogic158 _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact117 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic159 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact59 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact118 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic160 _ _ _ _ _ fact70 fact116 fact117 fact39 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact119 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ fact118 fact93 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact119 fact74 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact121 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic74 _ _ _ fact120 fact84 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact122 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact47 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact123 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact186 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact124 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic74 _ _ _ fact122 fact123 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact125 : ¬(PreconnectedSpace (sp1)) :=
  have _h277 : Nonempty (ℕ → unitInterval) := inferInstance
  have h279 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h279
  have h281 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h281
  have h280 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h281
    exact (inferInstance))
  let : Nonempty ℕ := h280
  have _h278 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact126 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h284 : Nonempty (ℕ → unitInterval) := inferInstance
  have h286 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h286
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  have h287 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h288
    exact (inferInstance))
  let : Nonempty ℕ := h287
  have _h285 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact127 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact128 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h294 : Nonempty (ℕ → Bool) := inferInstance
  have h296 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h296
  have _h295 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h296
    exact (inferInstance))
  propLogic61 _ _ _ fact127 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact129 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic123 _ _ _ fact128 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact130 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact131 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic121 _ _ _ fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact132 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact131 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic121 _ _ _ fact52 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact134 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic121 _ _ _ fact58 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact135 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic121 _ _ _ fact60 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact136 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic121 _ _ _ fact62 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic121 _ _ _ fact64 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact138 : ¬(DiscreteTopology (sp1)) :=
  propLogic121 _ _ _ fact43 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact139 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic121 _ _ _ fact66 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact140 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact142 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h325 : Nonempty (ℕ → Bool) := inferInstance
  have h327 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h327
  have _h326 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h327
    exact (inferInstance))
  propLogic62 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact143 : ¬(CompactSpace (sp1)) :=
  propLogic123 _ _ _ fact142 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact144 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact145 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact146 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact147 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact146 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact148 : LocallyCompactSpace (sp1) :=
  propLogic120 _ _ _ fact78 fact147 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact149 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact150 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact149 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact151 : SigmaCompactSpace (sp1) :=
  propLogic120 _ _ _ fact81 fact150 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic121 _ _ _ fact87 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact153 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact154 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic10 _ _ _ fact154 fact43 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact156 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact157 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact158 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact159 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic61 _ _ _ fact158 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact160 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic165 _ _ _ fact155 fact159 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact161 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic197 _ _ _ Shared01.fact177 Shared01.fact161 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact162 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h365 : Nonempty (ℕ → unitInterval) := inferInstance
  have h367 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h367
  have h369 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h369
  have h368 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h369
    exact (inferInstance))
  let : Nonempty ℕ := h368
  have _h366 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic198 _ _ _ fact161 fact128 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact162 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact164 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact165 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact166 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact167 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact168 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact169 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h384 : Nonempty (ℕ → Bool) := inferInstance
  propLogic97 _ _ _ _ _ _ fact165 fact166 fact167 fact168 fact158 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact170 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic117 _ _ _ _ _ fact169 Shared02.fact33 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact171 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic36 _ _ _ fact164 fact170 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic153 _ _ _ fact99 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact174 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact167 Shared02.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact175 : SecondCountableTopology (sp1) :=
  propLogic120 _ _ _ fact96 fact174 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact176 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic121 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h399 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h392 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact175 fact176 h399
  exact h392
private theorem fact178 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic121 _ _ _ fact111 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact179 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic121 _ _ _ fact110 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact180 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic121 _ _ _ fact109 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact181 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic121 _ _ _ fact108 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact182 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic120 _ _ _ fact84 fact183 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact185 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact186 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic29 _ _ _ fact185 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact187 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic120 _ _ _ fact123 fact186 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact188 : ¬(PreconnectedSpace (sp3)) :=
  have _h421 : Nonempty (ℕ → Bool) := inferInstance
  have _h422 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h425 : Nonempty (ℕ → Bool) := inferInstance
  have _h426 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact190 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact127 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic56 _ _ _ fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact193 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact192 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact194 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic56 _ _ _ fact52 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact195 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic56 _ _ _ fact58 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic56 _ _ _ fact60 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ fact62 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic50 _ _ _ fact198 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact200 : ¬(DiscreteTopology (sp3)) :=
  propLogic50 _ _ _ fact157 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic56 _ _ _ fact66 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact202 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact204 : CompactSpace (sp3) :=
  propLogic74 _ _ _ fact165 fact71 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact205 : LocallyCompactSpace (sp3) :=
  propLogic74 _ _ _ fact146 fact78 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact206 : SigmaCompactSpace (sp3) :=
  propLogic74 _ _ _ fact149 fact81 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact207 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact208 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact209 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact207 fact208 fact149 fact209 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ fact210 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact212 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic57 _ _ _ fact158 fact155 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact213 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h473 : Nonempty (ℕ → Bool) := inferInstance
  have _h474 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic82 _ _ _ fact127 fact161 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact214 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact213 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact215 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact169 fact164 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact166 fact182 fact167 fact157 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact218 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact219 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ fact165 fact71 fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic56 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact221 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic56 _ _ _ fact111 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact222 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ fact110 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact223 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ fact109 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact224 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ fact108 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic74 _ _ _ fact182 fact84 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact226 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic74 _ _ _ fact185 fact123 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact227 : ¬(PreconnectedSpace (sp5)) :=
  have h504 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h504
  have _h503 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h504
    exact (inferInstance))
  have _h505 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact228 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h509 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h509
  have _h508 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h509
    exact (inferInstance))
  have _h510 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact229 : LocallyConnectedSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact62 fact161 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact231 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic56 _ _ _ fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ fact52 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact234 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ fact58 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact235 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic56 _ _ _ fact60 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact62 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic56 _ _ _ fact64 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact238 : ¬(DiscreteTopology (sp5)) :=
  propLogic56 _ _ _ fact43 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic56 _ _ _ fact66 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact240 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact241 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact227 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact242 : ¬(CompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact243 : LocallyCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact63 fact78 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact244 : SigmaCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact73 fact81 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact246 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic129 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h550 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h550
  have _h549 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h550
    exact (inferInstance))
  have _h551 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic168 _ _ _ _ _ Shared02.fact68 fact58 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact248 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact249 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic1 _ _ _ Shared02.fact49 fact164 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact251 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact252 : SecondCountableTopology (sp5) :=
  propLogic74 _ _ _ Shared02.fact72 fact96 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact253 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic56 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h566 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h561 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact252 fact253 h566
  exact h561
private theorem fact255 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic56 _ _ _ fact111 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact256 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact110 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact257 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact109 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact258 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact108 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact259 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact39 fact84 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact260 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact47 fact123 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact261 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact161 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact262 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact180 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact263 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic20 _ _ _ fact37 fact52 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact264 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact265 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact266 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ → unitInterval) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (ℕ → unitInterval)))
private theorem fact267 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic8 _ _ fact43 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic17 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact269 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact270 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact271 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact272 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact273 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact274 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact275 : ¬(Finite TopologyByExample.HawaiianEarring) := TopologyByExample.HawaiianEarring.not_finite
private theorem fact276 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact277 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic41 _ _ _ fact271 fact276 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact278 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic8 _ _ fact277 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact279 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic12 _ _ _ fact272 fact276 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact280 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic25 _ _ _ fact270 fact276 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact281 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic8 _ _ fact280 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact282 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact283 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact284 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact285 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic14 _ _ _ _ _ fact274 fact283 fact282 fact284 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic11 _ _ _ fact271 fact276 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact287 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact288 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact289 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact290 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact291 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact292 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact293 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact294 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact295 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact296 : BaireSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact295 fact291 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact297 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h633 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  propLogic8 _ _ fact289 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact298 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  propLogic16 _ _ _ _ _ fact283 fact296 fact294 fact297 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact299 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact300 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic27 _ _ _ _ fact270 fact299 fact297 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact303 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact304 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ _ fact295 fact303 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact305 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic23 _ _ _ _ _ fact270 fact304 fact296 fact301 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact307 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact308 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact309 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic3 _ _ _ _ _ fact294 fact291 fact299 fact288 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact310 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact311 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic5 _ _ _ _ fact310 fact304 fact291 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact312 : PerfectlyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact313 : CompletelyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic13 _ _ _ _ fact304 fact313 fact311 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact315 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact282 fact292 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact316 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact317 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ Shared01.fact47 Shared01.fact62 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact318 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact317 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact319 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact320 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ _ fact319 Shared01.fact62 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact321 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact322 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h675 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic4 _ _ _ Shared01.fact56 Shared01.fact57 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact323 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact325 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic199 _ _ _ _ _ _ Shared01.fact54 Shared01.fact76 Shared01.fact56 Shared01.fact68 fact324 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact327 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact328 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact329 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h689 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * - 
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h688 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic2 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact327 h689
    exact h688
private theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ _ Shared01.fact77 fact330 Shared01.fact58 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact332 : ¬(PreconnectedSpace (sp4)) :=
  have _h692 : Nonempty (ℕ → ℕ) := inferInstance
  have h695 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h695
  have h694 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h694
  have _h693 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact333 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h698 : Nonempty (ℕ → ℕ) := inferInstance
  have h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h701
  have h700 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h700
  have _h699 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact334 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic73 _ _ _ Shared02.fact44 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact335 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic61 _ _ _ fact334 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ fact332 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact337 : T1Space (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact75 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact338 : T1Space (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact186 Shared03.fact186 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact339 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact338 fact338 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact340 : T1Space (sp4) :=
  propLogic65 _ _ _ fact337 fact339 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact188 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact341 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact343 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic62 _ _ _ fact342 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact344 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic20 _ _ _ fact340 fact343 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact345 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact187 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact346 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact345 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact347 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic62 _ _ _ fact346 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact348 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact189 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact349 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact348 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact350 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic62 _ _ _ fact349 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact351 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact191 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact352 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact351 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic62 _ _ _ fact352 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact354 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact355 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic61 _ _ _ fact354 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact356 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact357 : ¬(DiscreteTopology (sp4)) :=
  propLogic61 _ _ _ fact356 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact179 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem fact359 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact358 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact360 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic62 _ _ _ fact359 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact361 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact362 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
private theorem fact363 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact167 Shared03.fact167 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem fact364 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact363 fact363 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact365 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic65 _ _ _ fact362 fact364 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact366 : ¬(ContractibleSpace (sp4)) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact367 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic8 _ _ fact332 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact368 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact38 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact369 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ fact368 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact370 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact371 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact372 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ fact371 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact373 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact374 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic61 _ _ _ fact373 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact375 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact178 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact376 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact375 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact377 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic62 _ _ _ fact376 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact378 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic78 _ _ fact378 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact380 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared03.fact169 Shared03.fact169 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact381 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic205 _ _ fact380 fact380 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact382 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic67 _ _ _ fact379 fact381 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact383 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact176 Shared03.fact176 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact384 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact383 fact383 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact385 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h806 : Nonempty (ℕ → ℕ) := inferInstance
  have h809 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h809
  have h808 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h808
  have _h807 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic99 _ _ _ fact334 fact384 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact386 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact385 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact387 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact388 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact389 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact65 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact390 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h821 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic80 _ _ _ _ _ fact387 fact388 fact389 fact378 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact391 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact392 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic206 _ _ fact391 fact391 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact393 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic29 _ _ _ fact390 fact392 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact394 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact395 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact396 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact395 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact397 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic70 _ _ _ fact396 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact150 Shared03.fact150 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact398 fact398 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact400 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic65 _ _ _ fact387 fact399 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact401 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact402 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic94 _ _ _ _ fact389 fact401 fact337 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem fact403 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact160 Shared03.fact160 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem fact404 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact403 fact403 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact405 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic65 _ _ _ fact402 fact404 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h849 : (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) → (TopologyByExample.EmbeddableInRealLine (sp4)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (¬(LocallyCompactSpace (sp4))) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp4
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) := h1
      let : TopologyByExample.EmbeddableInRealLine (sp4) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h832 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic207 (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (LocallyCompactSpace (sp4)) fact400 fact405 fact393 fact372 h849
    exact h832
private theorem fact407 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact408 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact407 fact389 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact409 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact162 Shared03.fact162 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem fact410 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact409 fact409 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact411 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic65 _ _ _ fact408 fact410 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact412 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact413 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact166 Shared03.fact166 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact414 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact413 fact413 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact415 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact412 fact414 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact416 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact417 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact161 Shared03.fact161 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact418 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact417 fact417 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact419 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact416 fact418 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact420 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact58 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact421 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact422 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact423 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ _ fact401 fact422 fact416 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact424 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact190 Shared03.fact190 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact425 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact424 fact424 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact426 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact423 fact425 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact427 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact183 Shared03.fact183 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact428 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact427 fact427 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact429 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic65 _ _ _ fact388 fact428 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact430 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h897 : Nonempty (ℕ → Bool) := inferInstance
  have h899 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h899
  have _h898 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h899
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact431 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h902 : Nonempty (ℕ → Bool) := inferInstance
  have h904 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h904
  have _h903 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h904
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact432 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact127 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact433 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact430 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact434 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic8 _ _ fact433 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact435 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact436 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact435 Shared03.fact107 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact437 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact438 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact437 Shared03.fact97 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact439 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact108 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact440 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact439 Shared03.fact108 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact441 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact166 Shared03.fact110 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact442 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact198 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact443 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact157 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact444 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact98 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact445 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact444 Shared03.fact98 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact446 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact447 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact448 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact447 Shared03.fact88 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact449 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact431 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact450 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic8 _ _ fact430 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact451 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact165 Shared03.fact73 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact452 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact146 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact453 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact149 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact454 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact210 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact455 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact456 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h953 : Nonempty (ℕ → Bool) := inferInstance
  have h955 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h955
  have _h954 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h955
    exact (inferInstance))
  propLogic99 _ _ _ fact127 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact457 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact458 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic29 _ _ _ fact169 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact459 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact460 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic70 _ _ _ fact217 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact461 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h966 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h965 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic177 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact165 Shared03.fact73 fact461 Shared03.fact93 h966
    exact h965
private theorem fact463 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact446 Shared03.fact83 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact464 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact465 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact464 Shared03.fact85 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact466 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact467 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact466 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact468 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact469 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact468 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h984 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h983 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact461 h984
    exact h983
private theorem fact471 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact167 fact470 fact468 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact472 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact471 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact473 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact182 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact474 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact185 Shared03.fact102 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact475 : ¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h993 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h993
  have _h992 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h995 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h995
  have _h994 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact476 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h999 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h999
  have _h998 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h1001 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1001
  have _h1000 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact477 : ¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7 _ _ fact475 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact478 : ¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic20 _ _ _ fact339 fact342 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact479 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact182 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact480 : ¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact479 («conditional_rule.sum-scattered» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact481 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact165 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact482 : ¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact481 («conditional_rule.sum-discrete» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact483 : ¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7 _ _ fact476 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact484 : ¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic8 _ _ fact475 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact485 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ Shared03.fact153 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact486 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic203 _ _ fact485 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact487 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact174 Shared03.fact174 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact488 : LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact487 fact487 («conditional_rule.sum-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact489 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic200 _ _ Shared03.fact172 Shared03.fact172 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact490 : SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic201 _ _ fact489 fact489 («conditional_rule.sum-sigma-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact491 : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic208 _ _ _ _ _ fact384 fact404 fact392 fact381 (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h4 := h4))
private theorem fact492 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic209 _ _ _ _ fact404 fact491 fact346 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h3 := h3))
private theorem fact493 : TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact494 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic210 _ _ Shared03.fact181 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact495 : ¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic211 _ _ fact494 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1042 : (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      intro h1 h2 h3
      let : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h1
      let : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h2
      exact («conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-linearly-orderable» (X := X) (h3 := h3) : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)
    have h1041 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic212 (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) fact404 fact491 fact346 h1042
    exact h1041
private theorem fact497 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic7 _ _ Shared03.fact78 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact498 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic8 _ _ fact497 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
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
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact46, fact47, fact51, fact54, fact57, fact53, fact59, fact61, fact63, fact65, fact44, fact67, fact56, fact68, fact69, fact72, fact79, fact82, fact88, fact42, fact89, fact90, fact97, fact98, fact100, fact102, fact104, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact46) (dec_false fact47) (dec_false fact51) (dec_false fact54) (dec_false fact57) (dec_false fact53) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact44) (dec_false fact67) (dec_false fact56) (dec_false fact68) (dec_false fact69) (dec_true fact72) (dec_true fact79) (dec_true fact82) (dec_false fact88) (dec_true fact42) (dec_false fact89) (dec_false fact90) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact121, fact124⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact125, fact126, fact129, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact131, fact140, fact141, fact143, fact148, fact151, fact152, fact160, fact162, fact163, fact171, fact172, fact173, fact177, fact176, fact178, fact179, fact180, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact125) (dec_false fact126) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact131) (dec_false fact140) (dec_false fact141) (dec_false fact143) (dec_true fact148) (dec_true fact151) (dec_false fact152) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact177) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact184, fact187⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact188, fact189, fact190, fact191, fact193, fact194, fact195, fact196, fact197, fact199, fact200, fact201, fact192, fact202, fact203, fact204, fact205, fact206, fact211, fact212, fact213, fact214, fact215, fact216, fact218, fact219, fact220, fact221, fact222, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact192) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact225, fact226⟩, realises38⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact227, fact228, fact229, fact230, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact231, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact254, fact253, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact231) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact254) (dec_false fact253) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact259, fact260⟩, realises43⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨fact261, fact262, fact161, fact263, fact264, fact52, fact58, fact60, fact62, fact64, fact43, fact66, fact55, fact86, fact265, fact71, fact78, fact81, fact87, fact155, fact154, fact153, fact164, fact268, fact99, fact101, fact103, fact111, fact110, fact109, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true fact261) (dec_true fact262) (dec_true fact161) (dec_false fact263) (dec_false fact264) (dec_false fact52) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact43) (dec_false fact66) (dec_false fact55) (dec_true fact86) (dec_true fact265) (dec_true fact71) (dec_true fact78) (dec_true fact81) (dec_false fact87) (dec_false fact155) (dec_true fact154) (dec_true fact153) (dec_true fact164) (dec_false fact268) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact111) (dec_false fact110) (dec_false fact109) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨fact84, fact123⟩, realises46⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact270, fact269, fact273, fact277, fact278, fact279, fact280, fact281, fact285, fact286, fact276, fact287, fact288, fact289, fact290, fact274, fact293, fact294, fact298, fact300, fact301, fact302, fact305, fact306, fact307, fact284, fact308, fact309, fact310, fact311, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact270) (dec_true fact269) (dec_true fact273) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact285) (dec_false fact286) (dec_false fact276) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_true fact274) (dec_true fact293) (dec_true fact294) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact284) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact315, fact316⟩, realises120⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared01.fact56, Shared01.fact55, Shared01.fact70, fact317, fact318, Shared01.fact72, Shared01.fact78, Shared01.fact79, Shared01.fact80, Shared01.fact75, fact320, Shared01.fact73, fact321, fact322, Shared01.fact59, Shared01.fact53, Shared01.fact68, Shared01.fact65, Shared01.fact71, Shared01.fact63, fact323, fact324, fact325, fact326, Shared01.fact74, fact327, Shared01.fact57, fact328, fact329, Shared01.fact58, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared01.fact56) (dec_true Shared01.fact55) (dec_true Shared01.fact70) (dec_false fact317) (dec_false fact318) (dec_false Shared01.fact72) (dec_false Shared01.fact78) (dec_false Shared01.fact79) (dec_false Shared01.fact80) (dec_false Shared01.fact75) (dec_false fact320) (dec_false Shared01.fact73) (dec_true fact321) (dec_true fact322) (dec_false Shared01.fact59) (dec_false Shared01.fact53) (dec_true Shared01.fact68) (dec_true Shared01.fact65) (dec_false Shared01.fact71) (dec_false Shared01.fact63) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false Shared01.fact74) (dec_true fact327) (dec_true Shared01.fact57) (dec_true fact328) (dec_true fact329) (dec_true Shared01.fact58) (dec_true fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared01.fact54, Shared01.fact76⟩, realises162⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact332, fact333, fact335, fact336, fact344, fact343, fact347, fact350, fact353, fact355, fact357, fact360, fact365, fact366, fact367, fact369, fact372, fact374, fact377, fact382, fact385, fact386, fact393, fact394, fact397, fact406, fact405, fact411, fact415, fact419, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact344) (dec_false fact343) (dec_false fact347) (dec_false fact350) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact360) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact369) (dec_false fact372) (dec_false fact374) (dec_false fact377) (dec_false fact382) (dec_false fact385) (dec_false fact386) (dec_true fact393) (dec_false fact394) (dec_false fact397) (dec_true fact406) (dec_true fact405) (dec_true fact411) (dec_true fact415) (dec_true fact419) (dec_true fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact400, fact429⟩, realises176⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact430, fact431, fact432, fact433, fact434, fact436, fact438, fact440, fact441, fact442, fact443, fact445, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact462, fact463, fact465, fact467, fact469, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact436) (dec_true fact438) (dec_true fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_true fact445) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_true fact462) (dec_true fact463) (dec_true fact465) (dec_true fact467) (dec_true fact469) (dec_true fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨fact473, fact474⟩, realises181⟩
-- 0010000000001000110011110111111: four-real-lines
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) := ⟨fact475, fact476, fact384, fact477, fact478, fact342, fact346, fact349, fact352, fact480, fact482, fact359, fact364, fact483, fact484, fact486, fact488, fact490, fact376, fact381, fact491, fact493, fact392, fact492, fact495, fact496, fact404, fact410, fact414, fact418, fact425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact475) (dec_false fact476) (dec_true fact384) (dec_false fact477) (dec_false fact478) (dec_false fact342) (dec_false fact346) (dec_false fact349) (dec_false fact352) (dec_false fact480) (dec_false fact482) (dec_false fact359) (dec_true fact364) (dec_false fact483) (dec_false fact484) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_false fact376) (dec_false fact381) (dec_true fact491) (dec_true fact493) (dec_true fact392) (dec_true fact492) (dec_false fact495) (dec_true fact496) (dec_true fact404) (dec_true fact410) (dec_true fact414) (dec_true fact418) (dec_true fact425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), inferInstance, ⟨fact399, fact428⟩, realises182⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared03.fact78, Shared03.fact79, Shared03.fact95, fact497, fact498, Shared03.fact107, Shared03.fact97, Shared03.fact108, Shared03.fact110, Shared03.fact89, Shared03.fact69, Shared03.fact98, Shared03.fact88, Shared03.fact80, Shared03.fact87, Shared03.fact73, Shared03.fact94, Shared03.fact103, Shared03.fact96, Shared03.fact90, Shared03.fact92, Shared03.fact72, Shared03.fact82, Shared03.fact66, Shared03.fact100, Shared03.fact93, Shared03.fact83, Shared03.fact85, Shared03.fact86, Shared03.fact84, Shared03.fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared03.fact78) (dec_false Shared03.fact79) (dec_true Shared03.fact95) (dec_false fact497) (dec_false fact498) (dec_true Shared03.fact107) (dec_true Shared03.fact97) (dec_true Shared03.fact108) (dec_true Shared03.fact110) (dec_true Shared03.fact89) (dec_true Shared03.fact69) (dec_true Shared03.fact98) (dec_true Shared03.fact88) (dec_false Shared03.fact80) (dec_false Shared03.fact87) (dec_true Shared03.fact73) (dec_true Shared03.fact94) (dec_true Shared03.fact103) (dec_false Shared03.fact96) (dec_true Shared03.fact90) (dec_true Shared03.fact92) (dec_true Shared03.fact72) (dec_true Shared03.fact82) (dec_true Shared03.fact66) (dec_false Shared03.fact100) (dec_true Shared03.fact93) (dec_true Shared03.fact83) (dec_true Shared03.fact85) (dec_true Shared03.fact86) (dec_true Shared03.fact84) (dec_true Shared03.fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared03.fact70, Shared03.fact102⟩, realises188⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
