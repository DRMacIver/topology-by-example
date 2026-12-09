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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp2 := (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp4 := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp5 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp7 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp8 := (TopologyByExample.CombSpace) ⊕ (ℕ)
private theorem fact0 : PreconnectedSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact9 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact1 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact22 Shared02.fact325 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h6 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h7 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact11 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic110 _ _ _ Shared03.fact15 Shared02.fact332 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h14 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h15 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact30 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h18 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h19 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact23 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h22 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h23 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact31 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact8 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h26 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h27 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact32 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact9 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h30 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h31 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic55 _ _ _ Shared03.fact26 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact10 : ¬(DiscreteTopology (sp1)) :=
  have _h34 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic45 _ _ Shared03.fact12 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact11 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h38 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared03.fact24 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact12 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h41 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h42 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact14 Shared03.fact16 Shared02.fact351 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact13 : ContractibleSpace (sp1) :=
  propLogic54 _ _ _ Shared03.fact10 Shared02.fact324 («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic113 _ _ _ Shared02.fact331 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact15 : ¬(CompactSpace (sp1)) :=
  have _h49 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h50 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic57 _ _ _ Shared02.fact319 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact16 : ¬(LocallyCompactSpace (sp1)) :=
  have _h53 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h54 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact344 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact17 : ¬(SigmaCompactSpace (sp1)) :=
  have _h57 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h58 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic57 _ _ _ Shared02.fact318 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact18 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic56 _ _ _ Shared03.fact21 Shared02.fact346 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic55 _ _ _ Shared03.fact16 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact20 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h66 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h67 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic57 _ _ _ Shared02.fact353 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic114 _ _ _ fact20 fact18 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact23 : SecondCountableTopology (sp1) :=
  propLogic13 _ _ _ Shared03.fact28 Shared02.fact334 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact24 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact7 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact25 : BaireSpace (sp1) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic76 _ _ _ _ _ fact0 fact23 fact25 fact21 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h83 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h84 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic111 _ _ _ Shared03.fact25 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact29 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h88 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic115 _ _ _ _ _ Shared03.fact1 Shared03.fact19 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact30 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h91 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h92 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic110 _ _ _ Shared03.fact30 Shared02.fact347 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h95 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h96 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact339 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h99 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h100 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact338 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h103 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h104 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact336 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  have _h108 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ Shared02.fact335 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact29 Shared02.fact328 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact36 : ¬(PreconnectedSpace (sp4)) :=
  have _h113 : Nonempty (ℕ → ℝ) := inferInstance
  have h115 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h115
  have _h114 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact37 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h118 : Nonempty (ℕ → ℝ) := inferInstance
  have h120 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h120
  have _h119 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact38 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact113 Shared03.fact60 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact39 : LocallyConnectedSpace (sp4) :=
  propLogic53 _ _ _ Shared03.fact217 fact38 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact40 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact41 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic47 _ _ _ Shared03.fact208 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact42 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact43 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact124 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ fact43 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact45 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact135 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact46 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ fact45 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact47 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact137 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic41 _ _ _ fact47 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact49 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact140 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ fact49 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared01.fact445 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic41 _ _ _ fact51 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact53 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact123 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact54 : ¬(DiscreteTopology (sp4)) :=
  propLogic41 _ _ _ fact53 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact55 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic146 _ _ _ Shared02.fact134 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic41 _ _ _ fact55 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact57 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact58 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact59 : ¬(CompactSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact184 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact60 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact212 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact61 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact225 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact62 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic147 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic148 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact65 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic87 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact206 fact64 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact129 Shared03.fact68 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact69 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact437 Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic150 _ _ _ _ _ _ _ _ _ _ Shared03.fact224 fact68 Shared03.fact209 fact69 fact70 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact73 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic151 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic46 _ _ _ fact73 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact75 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact93 Shared03.fact67 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact76 : SecondCountableTopology (sp4) :=
  propLogic53 _ _ _ Shared03.fact195 fact75 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact77 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic47 _ _ _ Shared03.fact207 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h201 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h194 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact76 fact77 h201
  exact h194
private theorem fact79 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact203 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact80 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact202 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact81 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact197 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact82 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact196 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact83 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact79 Shared03.fact37 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic53 _ _ _ Shared03.fact187 fact83 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact85 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic53 _ _ _ Shared03.fact224 fact68 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact86 : ¬(PreconnectedSpace (sp0)) :=
  have h218 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h218
  have _h217 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  have _h219 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h223 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h223
  have _h222 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  have _h224 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact88 : LocallyConnectedSpace (sp0) :=
  propLogic54 _ _ _ fact38 Shared01.fact348 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact89 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact86 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic57 _ _ _ Shared01.fact338 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact93 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic55 _ _ _ fact45 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic55 _ _ _ fact47 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic55 _ _ _ fact51 («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact97 : ¬(DiscreteTopology (sp0)) :=
  propLogic55 _ _ _ fact53 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact99 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact100 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact101 : ¬(CompactSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact325 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact102 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact103 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact440 Shared03.fact69 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact104 : SigmaCompactSpace (sp0) :=
  propLogic54 _ _ _ fact103 Shared01.fact343 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact106 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic152 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic153 _ _ _ _ _ _ _ _ _ _ _ _ _ fact64 Shared01.fact334 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact109 : SecondCountableTopology (sp0) :=
  propLogic54 _ _ _ fact75 Shared01.fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact110 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact115 Shared03.fact71 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
private theorem fact111 : T2Space (sp0) :=
  propLogic54 _ _ _ fact110 Shared01.fact339 («conditional_rule.sum-t2» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact112 : BaireSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact417 Shared03.fact38 («conditional_rule.sum-baire» (X := (unitInterval)) (Y := (Bool)))
private theorem fact113 : BaireSpace (sp0) :=
  propLogic54 _ _ _ fact112 Shared01.fact323 («conditional_rule.sum-baire» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact114 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic86 _ _ _ _ _ _ fact104 fact109 fact111 fact113 fact102 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact115 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic111 _ _ _ fact73 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact117 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic57 _ _ _ Shared01.fact335 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h287 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h284 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact109 fact117 h287
  exact h284
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic57 _ _ _ Shared01.fact333 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact430 Shared03.fact52 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact121 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic54 _ _ _ fact120 Shared01.fact336 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact122 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact427 Shared03.fact50 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact123 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic54 _ _ _ fact122 Shared01.fact332 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact452 Shared03.fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact125 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic54 _ _ _ fact124 Shared01.fact358 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic54 _ _ _ fact83 Shared01.fact322 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact127 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic54 _ _ _ fact68 Shared01.fact354 («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(PreconnectedSpace (sp3)) :=
  have h308 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h308
  have h309 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h309
  have _h307 : Nonempty (sp6) := inferInstance
  have _h310 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h314 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h314
  have h315 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h315
  have _h313 : Nonempty (sp6) := inferInstance
  have _h316 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact130 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic57 _ _ _ Shared02.fact406 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact132 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic55 _ _ _ Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact134 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact267 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact262 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact136 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact269 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic57 _ _ _ Shared02.fact410 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(DiscreteTopology (sp3)) :=
  propLogic57 _ _ _ Shared02.fact391 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic55 _ _ _ Shared02.fact254 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact141 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact142 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact143 : ¬(CompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared02.fact375 («conditional_rule.sum-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact144 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared02.fact404 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared02.fact416 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact146 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic50 _ _ _ Shared02.fact368 Shared01.fact91 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic55 _ _ _ fact146 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic56 _ _ _ Shared02.fact241 Shared01.fact44 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h358 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h358
  have h359 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h359
  have _h357 : Nonempty (sp6) := inferInstance
  have _h360 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic154 _ _ _ _ _ Shared02.fact262 Shared01.fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact151 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ _ Shared02.fact259 Shared02.fact381 Shared02.fact249 Shared02.fact383 Shared02.fact209 («conditional_rule.sum-lc-nlc-symmetry» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact153 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic113 _ _ _ Shared01.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact154 : SecondCountableTopology (sp3) :=
  propLogic54 _ _ _ Shared02.fact257 Shared02.fact396 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact155 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic55 _ _ _ Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h375 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h370 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact154 fact155 h375
  exact h370
private theorem fact157 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact222 Shared02.fact398 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact158 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact228 Shared02.fact399 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact159 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact219 Shared02.fact387 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact160 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact270 Shared02.fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact161 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact185 Shared02.fact378 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact162 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact259 Shared02.fact381 («conditional_rule.sum-separable» (X := (sp6)) (Y := (ℕ → ℕ)))
private theorem fact163 : ¬(PreconnectedSpace (sp7)) :=
  have _h389 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h390 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h393 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h394 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact165 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact406 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact166 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact167 : T1Space (sp7) :=
  propLogic54 _ _ _ Shared02.fact214 Shared01.fact33 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact168 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact266 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact169 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact239 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact268 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact273 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact410 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact174 : ¬(DiscreteTopology (sp7)) :=
  propLogic57 _ _ _ Shared02.fact391 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact253 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact176 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic54 _ _ _ Shared02.fact215 Shared01.fact43 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact177 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact178 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact179 : ¬(CompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact375 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact180 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact404 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact181 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact416 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact182 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic55 _ _ _ Shared01.fact91 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic56 _ _ _ Shared01.fact85 Shared01.fact44 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h435 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h436 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic154 _ _ _ _ _ Shared02.fact239 Shared01.fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ _ Shared02.fact258 Shared02.fact381 Shared02.fact248 Shared02.fact383 Shared01.fact73 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact188 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic113 _ _ _ Shared01.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact189 : SecondCountableTopology (sp7) :=
  propLogic54 _ _ _ Shared02.fact207 Shared02.fact396 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact190 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic55 _ _ _ Shared02.fact226 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h451 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h446 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact189 fact190 h451
  exact h446
private theorem fact192 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact216 Shared02.fact398 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact217 Shared02.fact399 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact194 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact218 Shared02.fact387 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact100 Shared02.fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact184 Shared02.fact378 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact197 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact258 Shared02.fact381 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℕ)))
private theorem fact198 : ¬(PreconnectedSpace (sp6)) :=
  have _h465 : Nonempty (ℕ → Bool) := inferInstance
  have _h466 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact199 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h469 : Nonempty (ℕ → Bool) := inferInstance
  have _h470 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic47 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact200 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic132 _ _ _ Shared00.fact59 Shared02.fact265 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact201 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact200 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact202 : ¬(ContractibleSpace (sp6)) :=
  propLogic47 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic43 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact204 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h481 : Nonempty (ℕ → Bool) := inferInstance
  have _h482 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic156 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact200 Shared02.fact204 Shared02.fact208 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact205 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact207 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h489 : Nonempty (ℕ → Bool) := inferInstance
  have _h490 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic43 _ _ _ Shared01.fact257 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact208 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact209 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact210 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact211 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact212 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact213 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact215 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic36 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact217 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact218 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact219 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact220 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic30 _ _ _ fact208 fact219 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact221 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic77 _ _ _ fact212 fact220 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact222 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact224 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact225 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact226 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact227 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact228 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact229 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact230 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic13 _ _ _ fact228 fact229 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact231 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact232 : BaireSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic49 _ _ _ _ _ fact213 fact232 fact231 fact226 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact234 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact235 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic5 _ _ fact222 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic28 _ _ _ _ fact208 fact234 fact235 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact237 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact238 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact239 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact240 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic40 _ _ _ fact212 fact239 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic103 _ _ _ _ _ _ fact211 fact240 fact208 fact230 fact210 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact243 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h545 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h544 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic77 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact208 fact210 h545
  exact h544
private theorem fact245 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact246 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic20 _ _ _ _ _ fact231 fact228 fact234 fact224 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact247 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact248 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact249 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact250 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic21 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact251 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic22 _ _ _ _ fact247 fact250 fact228 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact252 : PerfectlyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact253 : CompletelyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact254 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic19 _ _ _ _ fact250 fact253 fact251 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact255 : ¬(PreconnectedSpace (sp2)) :=
  have h567 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h567
  have h568 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h568
  have h566 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h566
  have _h565 : Nonempty (sp3) := inferInstance
  have h570 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h570
  have _h569 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h570
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h575 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h575
  have h576 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h576
  have h574 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h574
  have _h573 : Nonempty (sp3) := inferInstance
  have h578 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h578
  have _h577 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h578
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact257 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic55 _ _ _ fact130 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact259 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic55 _ _ _ fact132 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact260 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact261 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ fact134 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact262 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ fact135 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact263 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic55 _ _ _ fact136 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic55 _ _ _ fact138 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact266 : ¬(DiscreteTopology (sp2)) :=
  propLogic55 _ _ _ fact139 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic55 _ _ _ fact140 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact268 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact269 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact255 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact270 : ¬(CompactSpace (sp2)) :=
  propLogic55 _ _ _ fact143 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact271 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ fact144 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact272 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic55 _ _ _ fact145 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact273 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact274 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic67 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact275 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h619 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h619
  have h620 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h620
  have h618 : Nonempty (sp6) := inferInstance
  let : Nonempty (sp6) := h618
  have _h617 : Nonempty (sp3) := inferInstance
  have h622 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h622
  have _h621 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h622
    exact (inferInstance))
  propLogic119 _ _ _ fact130 Shared03.fact60 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact277 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ _ fact162 Shared03.fact68 fact148 Shared03.fact36 fact151 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact279 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic113 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact280 : SecondCountableTopology (sp2) :=
  propLogic54 _ _ _ fact154 Shared03.fact67 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic55 _ _ _ fact155 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h637 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h632 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact280 fact281 h637
  exact h632
private theorem fact283 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic54 _ _ _ fact157 Shared03.fact51 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact284 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact158 Shared03.fact52 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact285 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact159 Shared03.fact50 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact160 Shared03.fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic54 _ _ _ fact161 Shared03.fact37 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact288 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic54 _ _ _ fact162 Shared03.fact68 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact289 : ¬(PreconnectedSpace (sp5)) :=
  have h652 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h652
  have h653 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h653
  have _h651 : Nonempty (sp6) := inferInstance
  have h655 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h655
  have _h654 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h655
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact290 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h659 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h659
  have h660 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h660
  have _h658 : Nonempty (sp6) := inferInstance
  have h662 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h662
  have _h661 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h662
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact291 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact252 («conditional_rule.sum-locally-connected» (X := (sp6)) (Y := (ℕ)))
private theorem fact292 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact293 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic55 _ _ _ Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp6)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact293 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact267 («conditional_rule.sum-totally-path-disconnected» (X := (sp6)) (Y := (ℕ)))
private theorem fact296 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact262 («conditional_rule.sum-totally-disconnected» (X := (sp6)) (Y := (ℕ)))
private theorem fact297 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact269 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (ℕ)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact256 («conditional_rule.sum-scattered» (X := (sp6)) (Y := (ℕ)))
private theorem fact300 : ¬(DiscreteTopology (sp5)) :=
  propLogic55 _ _ _ Shared02.fact225 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic55 _ _ _ Shared02.fact254 («conditional_rule.sum-punctiform» (X := (sp6)) (Y := (ℕ)))
private theorem fact302 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact303 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact304 : ¬(CompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared03.fact97 («conditional_rule.sum-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact305 : LocallyCompactSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact249 Shared02.fact26 («conditional_rule.sum-locally-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact306 : SigmaCompactSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact261 Shared02.fact38 («conditional_rule.sum-sigma-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact307 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (sp6)) (Y := (ℕ)))
private theorem fact308 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic67 _ _ _ Shared02.fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp6)) (Y := (ℕ)))
private theorem fact309 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h702 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h702
  have h703 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h703
  have _h701 : Nonempty (sp6) := inferInstance
  have h705 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h705
  have _h704 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h705
    exact (inferInstance))
  propLogic119 _ _ _ Shared02.fact252 Shared02.fact25 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp6)) (Y := (ℕ)))
private theorem fact310 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact309 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact311 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ _ Shared02.fact259 Shared03.fact115 Shared02.fact241 Shared03.fact78 Shared02.fact209 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp6)) (Y := (ℕ)))
private theorem fact312 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact313 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (ℕ)))
private theorem fact314 : SecondCountableTopology (sp5) :=
  propLogic54 _ _ _ Shared02.fact257 Shared03.fact122 («conditional_rule.sum-second-countable» (X := (sp6)) (Y := (ℕ)))
private theorem fact315 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic55 _ _ _ Shared02.fact227 («conditional_rule.sum-embeddable-in-real-line» (X := (sp6)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h720 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h715 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact314 fact315 h720
  exact h715
private theorem fact317 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact222 Shared03.fact94 («conditional_rule.sum-dim-at-most-one» (X := (sp6)) (Y := (ℕ)))
private theorem fact318 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact228 Shared03.fact99 («conditional_rule.sum-finite-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact319 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact219 Shared03.fact92 («conditional_rule.sum-countable-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact320 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact270 Shared03.fact125 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp6)) (Y := (ℕ)))
private theorem fact321 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact185 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (sp6)) (Y := (ℕ)))
private theorem fact322 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic54 _ _ _ Shared02.fact259 Shared03.fact115 («conditional_rule.sum-separable» (X := (sp6)) (Y := (ℕ)))
private theorem fact323 : ¬(PreconnectedSpace (sp8)) :=
  have _h734 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h736 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h736
  have _h735 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h736
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact324 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h739 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h741 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h741
  have _h740 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h741
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact325 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact237 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact326 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact323 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact327 : T1Space (sp8) :=
  propLogic54 _ _ _ Shared02.fact214 Shared03.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact328 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact266 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact330 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact239 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact331 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact268 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact273 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic55 _ _ _ Shared01.fact96 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact334 : ¬(DiscreteTopology (sp8)) :=
  propLogic55 _ _ _ Shared02.fact238 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact335 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact253 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact336 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic54 _ _ _ Shared02.fact215 Shared03.fact101 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact337 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact338 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact339 : ¬(CompactSpace (sp8)) :=
  propLogic57 _ _ _ Shared03.fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact340 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact248 Shared02.fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact341 : SigmaCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact212 Shared02.fact38 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact342 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic55 _ _ _ Shared01.fact91 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact343 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic67 _ _ _ Shared02.fact22 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact344 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h782 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h784 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h784
  have _h783 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h784
    exact (inferInstance))
  propLogic119 _ _ _ Shared02.fact237 Shared02.fact25 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact345 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact346 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ _ Shared02.fact258 Shared03.fact115 Shared01.fact85 Shared03.fact78 Shared01.fact73 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact347 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact348 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic111 _ _ _ Shared01.fact95 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact349 : SecondCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared02.fact207 Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact350 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic55 _ _ _ Shared02.fact226 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h799 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h794 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact349 fact350 h799
  exact h794
private theorem fact352 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact216 Shared03.fact94 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact353 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact217 Shared03.fact99 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact354 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact218 Shared03.fact92 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic54 _ _ _ Shared01.fact100 Shared03.fact125 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact184 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact357 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic54 _ _ _ Shared02.fact258 Shared03.fact115 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact358 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact360 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem fact361 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact362 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact361 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem fact364 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact365 : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact364 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact366 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem fact367 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact368 : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact369 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact370 : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic52 _ _ _ fact369 fact365 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact371 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic36 _ _ _ fact368 fact364 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact372 : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact373 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact374 : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact375 : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact376 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact377 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic21 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact378 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h844 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h837 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic37 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact377 fact378 h844
    exact h837
private theorem fact380 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact381 : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact382 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact383 : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact384 : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact385 : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic13 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact386 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact387 : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem fact388 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic38 _ _ fact387 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact389 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic24 _ _ _ fact387 fact372 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact390 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact389 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact391 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic158 _ _ _ _ fact374 fact379 fact364 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact393 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic82 _ _ _ fact379 fact373 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)) (h2 := h2))
private theorem fact394 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact395 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact394 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact396 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h878 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h877 : CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact378 h878
    exact h877
private theorem fact398 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic19 _ _ _ _ fact377 fact397 fact396 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic13 _ _ _ fact366 fact384 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact400 : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact401 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h885 : Nonempty unitInterval := inferInstance
  have h887 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h887
  have _h886 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h887
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h890 : Nonempty unitInterval := inferInstance
  have h892 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h892
  have _h891 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h892
    exact (inferInstance))
  propLogic97 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact403 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact404 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact132 Shared03.fact72 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact405 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic3 _ _ _ fact404 fact43 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact406 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact431 Shared03.fact54 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact407 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact408 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact409 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact77 Shared03.fact40 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact410 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h909 : Nonempty unitInterval := inferInstance
  have h911 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h911
  have _h910 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h911
    exact (inferInstance))
  propLogic138 _ _ _ _ _ Shared02.fact135 Shared03.fact63 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact411 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact412 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h918 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h917 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic159 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact77 Shared03.fact40 Shared01.fact420 Shared03.fact41 h918
    exact h917
private theorem fact414 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared02.fact92 Shared03.fact49 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact415 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic145 _ _ _ Shared01.fact428 Shared03.fact51 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact0) (dec_true fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact24, fact35⟩, realises7⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact36, fact37, fact39, fact40, fact42, fact44, fact46, fact48, fact50, fact52, fact54, fact56, fact41, fact57, fact58, fact59, fact60, fact61, fact63, fact65, fact66, fact67, fact71, fact72, fact74, fact78, fact77, fact79, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact36) (dec_false fact37) (dec_true fact39) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact41) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact78) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact84, fact85⟩, realises24⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact86, fact87, fact88, fact89, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact90, fact99, fact100, fact101, fact102, fact104, fact105, fact106, fact107, fact108, fact114, fact115, fact116, fact118, fact117, fact119, fact121, fact123, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact90) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_false fact117) (dec_false fact119) (dec_true fact121) (dec_true fact123) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact126, fact127⟩, realises81⟩
-- 0000000000000000000000000001111: sum(product(cantor-set, comb-space), baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ))) := ⟨fact128, fact129, fact130, fact131, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact132, fact141, fact142, fact143, fact144, fact145, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact156, fact155, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  Core.mk_realises 2013265920 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact132) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact156) (dec_false fact155) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265920 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact161, fact162⟩, realises102⟩
-- 0000000000001000000000000001111: sum(comb-space, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ))) := ⟨fact163, fact164, fact165, fact166, fact169, fact168, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact191, fact190, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  Core.mk_realises 2013270016 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact168) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_false fact190) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact196, fact197⟩, realises104⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact198, fact199, Shared02.fact252, fact200, fact201, Shared02.fact267, Shared02.fact262, Shared02.fact269, Shared02.fact274, Shared02.fact256, Shared02.fact225, Shared02.fact254, Shared02.fact240, fact202, fact203, Shared02.fact178, Shared02.fact249, Shared02.fact261, fact146, Shared02.fact241, fact204, fact205, Shared02.fact209, fact206, fact207, Shared02.fact243, Shared02.fact227, Shared02.fact222, Shared02.fact228, Shared02.fact219, Shared02.fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact198) (dec_false fact199) (dec_false Shared02.fact252) (dec_false fact200) (dec_false fact201) (dec_false Shared02.fact267) (dec_false Shared02.fact262) (dec_false Shared02.fact269) (dec_false Shared02.fact274) (dec_false Shared02.fact256) (dec_false Shared02.fact225) (dec_false Shared02.fact254) (dec_false Shared02.fact240) (dec_false fact202) (dec_false fact203) (dec_true Shared02.fact178) (dec_true Shared02.fact249) (dec_true Shared02.fact261) (dec_false fact146) (dec_false Shared02.fact241) (dec_false fact204) (dec_false fact205) (dec_false Shared02.fact209) (dec_false fact206) (dec_false fact207) (dec_false Shared02.fact243) (dec_false Shared02.fact227) (dec_true Shared02.fact222) (dec_true Shared02.fact228) (dec_true Shared02.fact219) (dec_true Shared02.fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared02.fact185, Shared02.fact259⟩, realises115⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact208, fact209, fact210, fact215, fact216, fact214, fact217, fact218, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact230, fact231, fact233, fact236, fact237, fact238, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact251, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact215) (dec_false fact216) (dec_false fact214) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_true fact230) (dec_true fact231) (dec_false fact233) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_true fact251) (dec_true fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact211, fact240⟩, realises122⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact259, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact282, fact281, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact259) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact282) (dec_false fact281) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact287, fact288⟩, realises126⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨fact289, fact290, fact291, fact292, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact293, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact316, fact315, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact293) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact316) (dec_false fact315) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨fact321, fact322⟩, realises134⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact323, fact324, fact325, fact326, fact329, fact328, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact351, fact350, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact329) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact351) (dec_false fact350) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_true fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact356, fact357⟩, realises136⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact370, fact371, fact372, fact373, fact380, fact381, fact382, fact374, fact385, fact386, fact388, fact387, fact389, fact390, fact391, fact392, fact393, fact378, fact379, fact394, fact395, fact396, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_true fact374) (dec_true fact385) (dec_true fact386) (dec_false fact388) (dec_true fact387) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact378) (dec_true fact379) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_true fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨fact399, fact400⟩, realises172⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact401, fact402, fact38, fact403, fact405, fact43, fact45, fact47, fact49, fact51, fact53, fact55, fact406, fact407, fact408, fact409, fact69, fact103, fact62, fact64, fact410, fact411, fact70, fact412, fact73, fact413, fact414, fact415, fact120, fact122, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact401) (dec_false fact402) (dec_true fact38) (dec_false fact403) (dec_false fact405) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact69) (dec_true fact103) (dec_false fact62) (dec_true fact64) (dec_false fact410) (dec_false fact411) (dec_false fact70) (dec_false fact412) (dec_false fact73) (dec_true fact413) (dec_true fact414) (dec_true fact415) (dec_true fact120) (dec_true fact122) (dec_true fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact83, fact68⟩, realises173⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
