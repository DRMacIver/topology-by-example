/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic3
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := ((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp3 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp5 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev sp6 := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp7 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp8 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp9 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp10 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3
  have h4 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h4
  have _h2 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h5 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h9 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h9
  have h10 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h10
  have _h8 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ Shared02.fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h17 : Nonempty (ℕ → Bool) := inferInstance
  have _h18 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic49 _ _ _ fact2 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact40 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact9 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact8 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact10 : TopologyByExample.TotallyPathDisconnectedSpace (sp1) :=
  propLogic63 _ _ _ fact9 Shared02.fact142 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h43 : Nonempty (ℕ → Bool) := inferInstance
  have _h44 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic49 _ _ _ fact14 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ fact15 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact17 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact18 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h51 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic93 _ _ fact17 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact19 : ¬(DiscreteTopology (sp1)) :=
  propLogic64 _ _ _ fact18 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact21 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact22 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact23 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h62 : Nonempty (ℕ → Bool) := inferInstance
  have _h63 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ _ _ Shared01.fact82 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact24 : ¬(CompactSpace (sp1)) :=
  propLogic64 _ _ _ fact23 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact25 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h69 : Nonempty (ℕ → Bool) := inferInstance
  have _h70 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ _ _ Shared01.fact81 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact25 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact27 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact28 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact29 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact28 Shared01.fact103 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact30 : SigmaCompactSpace (sp1) :=
  propLogic63 _ _ _ fact29 Shared02.fact136 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact31 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact32 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact4 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact33 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact34 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact35 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact31 fact33 fact28 fact34 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact36 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic55 _ _ _ fact35 Shared01.fact98 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact38 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact38 fact17 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic49 _ _ _ fact39 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact41 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic69 _ _ _ fact40 Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact30 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact43 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact42 Shared01.fact107 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h106 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h106
  have h107 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h107
  have _h105 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h108 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic180 _ _ _ _ _ _ _ _ _ _ _ fact43 Shared02.fact119 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact46 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact35 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact47 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact46 Shared01.fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact48 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact49 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact48 Shared01.fact101 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact50 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact31 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact32 Shared01.fact85 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact52 : BaireSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact53 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic14 _ _ fact25 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic136 _ _ _ _ _ _ fact29 fact49 fact50 fact52 fact53 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h132 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h132
  have h133 : Nonempty TopologyByExample.MetricFan := inferInstance
  let : Nonempty TopologyByExample.MetricFan := h133
  have _h131 : Nonempty ((ℕ → Bool) × (TopologyByExample.MetricFan)) := inferInstance
  have _h134 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ fact47 Shared02.fact121 fact43 Shared02.fact119 fact54 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact57 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact41 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ _ _ fact57 fact32 fact48 fact17 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact59 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h144 : Nonempty (ℕ → Bool) := inferInstance
  have _h145 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic58 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic94 _ _ _ fact59 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact61 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ _ fact49 Shared02.fact120 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic62 _ _ _ Shared02.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h153 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h148 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact61 fact62 h153
  exact h148
private theorem fact64 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact65 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic59 _ _ _ _ _ fact64 Shared01.fact90 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact66 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact57 Shared01.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact67 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact68 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic63 _ _ _ fact67 Shared02.fact125 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact69 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact70 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact69 Shared02.fact126 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact71 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact72 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact73 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact72 Shared01.fact89 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact74 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact73 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact75 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact8 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact76 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ fact75 Shared01.fact84 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact77 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact78 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact79 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ _ fact49 fact78 fact73 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
private theorem fact80 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact79 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ fact51 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact82 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ fact47 Shared02.fact121 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact83 : ¬(PreconnectedSpace (sp3)) :=
  have _h191 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h192 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact84 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h195 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h196 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact85 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic64 _ _ _ Shared01.fact97 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact86 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact83 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact87 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact88 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact89 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact108 Shared02.fact142 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact90 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact93 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact144 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact94 : ¬(DiscreteTopology (sp3)) :=
  propLogic64 _ _ _ Shared01.fact92 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact95 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact96 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact84 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact97 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact98 : ¬(CompactSpace (sp3)) :=
  propLogic64 _ _ _ Shared01.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact99 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ Shared01.fact81 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact100 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact99 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact101 : SigmaCompactSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact103 Shared02.fact136 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ Shared01.fact98 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic134 _ _ _ Shared01.fact96 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact104 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h237 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h238 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic180 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared02.fact119 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic163 _ _ _ _ _ _ _ Shared01.fact101 Shared02.fact120 Shared01.fact83 Shared01.fact92 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic94 _ _ _ Shared01.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact109 : SecondCountableTopology (sp3) :=
  propLogic63 _ _ _ Shared01.fact101 Shared02.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic62 _ _ _ Shared02.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h253 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h248 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact109 fact110 h253
  exact h248
private theorem fact112 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact91 Shared02.fact125 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact113 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact93 Shared02.fact126 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact114 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact89 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact115 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact109 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact85 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact117 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic63 _ _ _ Shared01.fact102 Shared02.fact121 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact118 : ¬(PreconnectedSpace (sp6)) :=
  have h268 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h268
  have h270 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h270
  have h269 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h270
    exact (inferInstance))
  let : Nonempty ℕ := h269
  have _h267 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h271 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact119 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h275 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h275
  have h277 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h277
  have h276 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h277
    exact (inferInstance))
  let : Nonempty ℕ := h276
  have _h274 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h278 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact120 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h282 : Nonempty (ℕ → Bool) := inferInstance
  have h284 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h284
  have _h283 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h284
    exact (inferInstance))
  propLogic49 _ _ _ fact2 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact121 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic64 _ _ _ fact120 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact118 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact123 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact124 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact125 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact8 Shared01.fact75 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact126 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic63 _ _ _ fact125 Shared02.fact142 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact127 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact130 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h305 : Nonempty (ℕ → Bool) := inferInstance
  have h307 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h307
  have _h306 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h307
    exact (inferInstance))
  propLogic49 _ _ _ fact14 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic64 _ _ _ fact130 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact132 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h313 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h313
  have _h312 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h313
    exact (inferInstance))
  propLogic93 _ _ fact17 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact133 : ¬(DiscreteTopology (sp6)) :=
  propLogic64 _ _ _ fact132 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact134 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact135 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact119 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact136 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact137 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h324 : Nonempty (ℕ → Bool) := inferInstance
  have h326 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h326
  have _h325 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h326
    exact (inferInstance))
  propLogic50 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact138 : ¬(CompactSpace (sp6)) :=
  propLogic64 _ _ _ fact137 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact139 : RegularSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact140 : RegularSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact139 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact141 : RegularSpace (sp6) :=
  propLogic63 _ _ _ fact140 Shared02.fact112 («conditional_rule.sum-regular» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact142 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact143 : WeaklyLocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact142 Shared01.fact77 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact144 : WeaklyLocallyCompactSpace (sp6) :=
  propLogic63 _ _ _ fact143 Shared02.fact115 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact145 : LocallyCompactSpace (sp6) :=
  propLogic1 _ _ _ fact141 fact144 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp6)))
private theorem fact146 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact28 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact147 : SigmaCompactSpace (sp6) :=
  propLogic63 _ _ _ fact146 Shared02.fact136 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic55 _ _ _ fact35 Shared01.fact63 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact149 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic64 _ _ _ fact148 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact150 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic49 _ _ _ fact39 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact151 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic69 _ _ _ fact150 Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact152 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact42 Shared01.fact67 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact153 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h359 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h359
  have h361 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h361
  have h360 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h361
    exact (inferInstance))
  let : Nonempty ℕ := h360
  have _h358 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h362 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic180 _ _ _ _ _ _ _ _ _ _ _ fact152 Shared02.fact119 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact154 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact153 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact155 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact46 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h370 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h370
  have h372 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h372
  have h371 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h372
    exact (inferInstance))
  let : Nonempty ℕ := h371
  have _h369 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  have _h373 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ fact155 Shared02.fact121 fact152 Shared02.fact119 Shared02.fact124 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact157 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact154 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h379 : Nonempty (ℕ → Bool) := inferInstance
  have h381 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h381
  have _h380 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h381
    exact (inferInstance))
  propLogic58 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact159 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic94 _ _ _ fact158 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact160 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact48 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact161 : SecondCountableTopology (sp6) :=
  propLogic63 _ _ _ fact160 Shared02.fact120 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic62 _ _ _ Shared02.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h391 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h384 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact161 fact162 h391
  exact h384
private theorem fact164 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic59 _ _ _ _ _ fact64 Shared01.fact60 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact165 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact57 Shared01.fact64 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact166 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact167 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic63 _ _ _ fact166 Shared02.fact125 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact168 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact169 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact168 Shared02.fact126 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact170 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact72 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact170 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact172 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h412 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h411 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact172 h412
    exact h411
private theorem fact174 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h414 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h414
  have _h413 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h414
    exact (inferInstance))
  propLogic60 _ _ _ Shared01.fact35 fact173 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact160 fact174 fact170 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic63 _ _ _ fact175 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact32 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact178 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic63 _ _ _ fact177 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact179 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic63 _ _ _ fact155 Shared02.fact121 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact180 : ¬(PreconnectedSpace (sp4)) :=
  have h427 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h427
  have h426 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h427
    exact (inferInstance))
  let : Nonempty ℕ := h426
  have _h425 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h428 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h433 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h433
  have h432 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h433
    exact (inferInstance))
  let : Nonempty ℕ := h432
  have _h431 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h434 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact182 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact123 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact186 : Countable (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact39 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact187 : T1Space (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact74 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact188 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact189 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact188 Shared01.fact75 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact190 : TopologyByExample.TotallyPathDisconnectedSpace (sp4) :=
  propLogic63 _ _ _ fact189 Shared02.fact142 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact191 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact192 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact194 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact144 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact195 : ¬(DiscreteTopology (sp4)) :=
  propLogic62 _ _ _ Shared02.fact128 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact196 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact197 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact198 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact199 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact200 : ¬(CompactSpace (sp4)) :=
  propLogic64 _ _ _ fact199 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact201 : RegularSpace (OnePoint (ℕ)) :=
  propLogic168 _ _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact202 : RegularSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact201 Shared01.fact69 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact203 : RegularSpace (sp4) :=
  propLogic63 _ _ _ fact202 Shared02.fact112 («conditional_rule.sum-regular» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact204 : CompactSpace (OnePoint (ℕ)) :=
  propLogic149 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact205 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact206 : WeaklyLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact205 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact207 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic63 _ _ _ fact206 Shared02.fact115 («conditional_rule.sum-weakly-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact208 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact203 fact207 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact209 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact210 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact209 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact211 : SigmaCompactSpace (sp4) :=
  propLogic63 _ _ _ fact210 Shared02.fact136 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic62 _ _ _ Shared02.fact137 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact213 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact214 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic134 _ _ _ fact213 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact215 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact55 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact216 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact215 fact187 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact217 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact216 Shared01.fact67 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h511 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h511
  have h510 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h511
    exact (inferInstance))
  let : Nonempty ℕ := h510
  have _h509 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h512 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic180 _ _ _ _ _ _ _ _ _ _ _ fact217 Shared02.fact119 («conditional_rule.sum-td-connected-symmetry» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact218 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h521 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h520 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic143 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact39 Shared01.fact35 h521
    exact h520
private theorem fact221 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic131 _ _ Shared01.fact47 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h524 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h519 : FirstCountableTopology (OnePoint (ℕ)) := propLogic33 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact220 fact221 h524
    exact h519
private theorem fact223 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact186 fact222 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact224 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact223 Shared01.fact71 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact225 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact215 Shared01.fact55 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact226 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared01.fact37 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact227 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic64 _ _ _ fact226 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic163 _ _ _ _ _ _ _ fact224 Shared02.fact120 fact225 fact227 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact229 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact219 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact230 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic73 _ _ _ Shared02.fact141 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : SecondCountableTopology (sp4) :=
  propLogic63 _ _ _ fact224 Shared02.fact120 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic62 _ _ _ Shared02.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h543 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h538 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact231 fact232 h543
  exact h538
private theorem fact234 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic146 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact51 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
private theorem fact235 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact234 Shared01.fact51 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact236 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic63 _ _ _ fact235 Shared02.fact125 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact237 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic146 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact52 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact238 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact237 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact239 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic63 _ _ _ fact238 Shared02.fact126 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic147 _ _ Shared01.fact50 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact241 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact240 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact242 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic63 _ _ _ fact241 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic148 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact76 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact244 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact243 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact245 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic63 _ _ _ fact244 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : T2Space (OnePoint (ℕ)) :=
  propLogic150 _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact247 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact58 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact248 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ _ fact204 fact246 fact247 fact215 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact249 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact248 fact221 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact249 fact205 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact251 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact250 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact252 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic63 _ _ _ fact251 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact253 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact46 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact254 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact253 Shared01.fact46 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact255 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic63 _ _ _ fact254 Shared02.fact121 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : T1Space (sp7) :=
  propLogic63 _ _ _ fact187 Shared02.fact143 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact257 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic173 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact258 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic174 _ _ _ fact215 fact257 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact259 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic134 _ _ _ fact258 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(DiscreteTopology (sp7)) :=
  propLogic64 _ _ _ fact226 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(Subsingleton (sp7)) :=
  propLogic7 _ _ fact260 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact262 : ¬(PreconnectedSpace (sp7)) :=
  propLogic193 _ _ _ _ fact256 fact259 fact261 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp7)))
private theorem fact263 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic63 _ _ _ fact188 Shared02.fact142 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact264 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  propLogic177 _ _ _ fact263 fact261 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp7)))
private theorem fact265 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic39 _ _ _ fact216 fact226 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact266 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic64 _ _ _ fact265 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact267 : CompactSpace (sp7) :=
  propLogic63 _ _ _ fact204 Shared02.fact109 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : NormalSpace (OnePoint (ℕ)) :=
  propLogic168 _ _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact269 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ _ Shared02.fact109 Shared02.fact135 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : NormalSpace (sp7) :=
  propLogic63 _ _ _ fact268 fact269 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic168 _ _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact272 : T0Space (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact65 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact273 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact274 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact275 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic6 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact276 : ¬(TopologyByExample.StronglyConnectedSpace (sp7)) :=
  propLogic94 _ _ _ fact275 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic172 _ _ _ _ fact267 fact270 fact276 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp7)))
private theorem fact278 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic62 _ _ _ Shared02.fact138 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic62 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic62 _ _ _ Shared02.fact144 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact264 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact286 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact262 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact287 : RegularSpace (sp7) :=
  propLogic63 _ _ _ fact201 Shared02.fact112 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic63 _ _ _ fact205 Shared02.fact115 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact290 : SigmaCompactSpace (sp7) :=
  propLogic63 _ _ _ fact209 Shared02.fact136 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic64 _ _ _ fact257 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ _ _ fact258 Shared02.fact128 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact292 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic163 _ _ _ _ _ _ _ fact223 Shared02.fact120 fact215 fact226 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact293 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic175 _ _ _ _ fact215 fact187 fact226 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact297 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic94 _ _ _ fact296 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic77 _ _ _ _ _ fact204 Shared02.fact109 Shared02.fact134 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic62 _ _ _ Shared02.fact129 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic63 _ _ _ fact234 Shared02.fact125 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact301 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic63 _ _ _ fact237 Shared02.fact126 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact302 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic63 _ _ _ fact240 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact303 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic63 _ _ _ fact243 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic63 _ _ _ fact250 Shared02.fact116 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact305 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic63 _ _ _ fact253 Shared02.fact121 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : ¬(PreconnectedSpace (sp9)) :=
  have _h689 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h690 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact307 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h693 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h694 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact308 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic191 _ _ _ Shared01.fact174 Shared01.fact158 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact309 : LocallyConnectedSpace (sp9) :=
  propLogic52 _ _ _ fact308 Shared01.fact135 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact310 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic14 _ _ fact306 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact311 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact312 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic49 _ _ _ fact311 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact313 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic7 _ _ fact312 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact186 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact315 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic49 _ _ _ fact314 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact316 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact185 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact317 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic49 _ _ _ fact316 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact318 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact187 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact319 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic49 _ _ _ fact318 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact320 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact189 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ fact320 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact322 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ Shared01.fact170 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic49 _ _ _ fact322 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact324 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic54 _ _ Shared01.fact170 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact325 : ¬(DiscreteTopology (sp9)) :=
  propLogic49 _ _ _ fact324 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact326 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact314 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact327 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic49 _ _ _ fact326 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact328 : ¬(ContractibleSpace (sp9)) :=
  propLogic14 _ _ fact307 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact329 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact330 : ¬(CompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared01.fact113 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact331 : ¬(WeaklyLocallyCompactSpace (sp9)) :=
  propLogic50 _ _ _ Shared01.fact112 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact332 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact331 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp9)))
private theorem fact333 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact148 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact334 : SigmaCompactSpace (sp9) :=
  propLogic52 _ _ _ fact333 Shared01.fact130 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact335 : T2Space (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact168 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact154 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact337 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact338 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact339 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact335 fact337 fact333 fact338 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact340 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic49 _ _ _ fact339 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact341 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact342 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact343 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact342 fact324 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact344 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic55 _ _ _ fact343 Shared01.fact129 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact345 : RegularSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact151 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact346 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact148 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact347 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
private theorem fact348 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h771 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h772 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic226 _ _ _ _ _ fact347 Shared01.fact133 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic14 _ _ fact348 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact350 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact182 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact351 : SecondCountableTopology (sp9) :=
  propLogic52 _ _ _ fact350 Shared01.fact142 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact352 : T2Space (sp9) :=
  propLogic52 _ _ _ fact335 Shared01.fact126 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact353 : BaireSpace (sp9) :=
  propLogic52 _ _ _ fact337 Shared01.fact111 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact354 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic136 _ _ _ _ _ _ fact334 fact351 fact352 fact353 fact332 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp9)))
private theorem fact355 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic14 _ _ fact349 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact356 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact357 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic58 _ _ _ fact356 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact358 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact359 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic49 _ _ _ fact358 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h793 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h790 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact351 fact359 h793
  exact h790
private theorem fact361 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact150 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact362 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact363 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact364 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact365 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic25 _ _ _ _ fact350 fact363 fact364 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact366 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ _ _ fact350 fact345 fact365 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact367 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact366 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact368 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic49 _ _ _ fact367 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact369 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ fact366 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact370 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ fact365 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact371 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ fact364 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic52 _ _ _ fact336 Shared01.fact110 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact373 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact183 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact374 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic52 _ _ _ fact373 Shared01.fact141 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact375 : ¬(PreconnectedSpace (sp10)) :=
  have h822 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h822
  have _h821 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h822
    exact (inferInstance))
  have _h823 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ Shared01.fact43 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact376 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h827 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h827
  have _h826 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h827
    exact (inferInstance))
  have _h828 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ Shared01.fact44 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact377 : LocallyConnectedSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact61 Shared01.fact135 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact378 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic108 _ _ _ Shared01.fact42 Shared01.fact128 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact379 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact378 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact380 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have h838 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h838
  have _h837 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h838
    exact (inferInstance))
  have _h839 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact137 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact381 : ¬(TotallyDisconnectedSpace (sp10)) :=
  have h843 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h843
  have _h842 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h843
    exact (inferInstance))
  have _h844 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact143 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact382 : ¬(TotallySeparatedSpace (sp10)) :=
  have h848 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h848
  have _h847 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h848
    exact (inferInstance))
  have _h849 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact144 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact383 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h853 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h853
  have _h852 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h853
    exact (inferInstance))
  have _h854 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact146 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact384 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  have h858 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h858
  have _h857 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h858
    exact (inferInstance))
  have _h859 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact140 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact385 : ¬(DiscreteTopology (sp10)) :=
  have h863 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h863
  have _h862 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h863
    exact (inferInstance))
  propLogic93 _ _ Shared01.fact121 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact386 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  have h867 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h867
  have _h866 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h867
    exact (inferInstance))
  have _h868 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic114 _ _ _ Shared01.fact138 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact387 : SigmaCompactSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact72 Shared01.fact130 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact388 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared01.fact114 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact389 : RegularSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact69 fact388 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact390 : T1Space (sp10) :=
  propLogic38 _ _ _ Shared01.fact74 Shared01.fact127 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact391 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  have h881 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h881
  have _h880 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h881
    exact (inferInstance))
  have _h882 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic114 _ _ _ Shared01.fact120 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact392 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic45 _ _ _ _ _ fact387 fact389 fact390 fact391 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp10)))
private theorem fact393 : ¬(ContractibleSpace (sp10)) :=
  propLogic49 _ _ _ Shared01.fact45 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact394 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic58 _ _ _ Shared01.fact53 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact395 : ¬(CompactSpace (sp10)) :=
  have h891 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h891
  have _h890 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h891
    exact (inferInstance))
  have _h892 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact396 : ¬(WeaklyLocallyCompactSpace (sp10)) :=
  have h897 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h897
  have _h896 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h897
    exact (inferInstance))
  have _h898 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact112 («conditional_rule.product-weakly-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact397 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic14 _ _ fact396 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp10)))
private theorem fact398 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic55 _ _ _ Shared01.fact63 Shared01.fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact399 : ¬(TopologyByExample.HasIsolatedPoint (sp10)) :=
  propLogic50 _ _ _ Shared01.fact129 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact400 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact401 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h907 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h907
  have _h906 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h907
    exact (inferInstance))
  have _h908 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact67 Shared01.fact118 fact400 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact402 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic14 _ _ fact401 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact403 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  have h914 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h914
  have _h913 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h914
    exact (inferInstance))
  have _h915 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact67 Shared01.fact46 Shared01.fact118 Shared01.fact142 fact400 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact404 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic14 _ _ fact402 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact405 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have h921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h921
  have _h920 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h921
    exact (inferInstance))
  have _h922 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ Shared01.fact70 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact406 : SecondCountableTopology (sp10) :=
  propLogic38 _ _ _ Shared01.fact71 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact407 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  have h929 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h929
  have _h928 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h929
    exact (inferInstance))
  have _h930 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic114 _ _ _ Shared01.fact122 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h932 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h924 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact406 fact407 h932
  exact h924
private theorem fact409 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic155 _ _ _ _ _ _ _ _ Shared01.fact35 Shared01.fact123 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact410 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact50 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact411 : CompletelyNormalSpace (sp10) :=
  have h940 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h940
  have _h939 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h940
    exact (inferInstance))
  propLogic60 _ _ _ Shared01.fact35 Shared01.fact116 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact412 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic12 _ _ _ _ fact406 fact411 fact410 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp10)))
private theorem fact413 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact38 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact414 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact46 Shared01.fact141 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact415 : ¬(PreconnectedSpace (sp5)) :=
  have h949 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h949
  have _h948 : Nonempty (sp9) := inferInstance
  have h951 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h951
  have _h950 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h951
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact416 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h955 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h955
  have _h954 : Nonempty (sp9) := inferInstance
  have h957 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h957
  have _h956 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h957
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact417 : LocallyConnectedSpace (sp5) :=
  propLogic63 _ _ _ fact309 Shared02.fact28 («conditional_rule.sum-locally-connected» (X := (sp9)) (Y := (Bool)))
private theorem fact418 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact415 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact419 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic64 _ _ _ fact312 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp9)) (Y := (Bool)))
private theorem fact420 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact419 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact421 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic64 _ _ _ fact315 («conditional_rule.sum-totally-path-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact422 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic64 _ _ _ fact317 («conditional_rule.sum-totally-disconnected» (X := (sp9)) (Y := (Bool)))
private theorem fact423 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic64 _ _ _ fact319 («conditional_rule.sum-totally-separated» (X := (sp9)) (Y := (Bool)))
private theorem fact424 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact321 («conditional_rule.sum-zero-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact425 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic64 _ _ _ fact323 («conditional_rule.sum-scattered» (X := (sp9)) (Y := (Bool)))
private theorem fact426 : ¬(DiscreteTopology (sp5)) :=
  propLogic64 _ _ _ fact325 («conditional_rule.sum-discrete» (X := (sp9)) (Y := (Bool)))
private theorem fact427 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic64 _ _ _ fact327 («conditional_rule.sum-punctiform» (X := (sp9)) (Y := (Bool)))
private theorem fact428 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact416 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact429 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact415 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact430 : ¬(CompactSpace (sp5)) :=
  propLogic64 _ _ _ fact330 («conditional_rule.sum-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact431 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  propLogic64 _ _ _ fact331 («conditional_rule.sum-weakly-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact432 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic14 _ _ fact431 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact433 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ fact334 Shared02.fact36 («conditional_rule.sum-sigma-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact434 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared02.fact29 («conditional_rule.sum-nowhere-locally-compact» (X := (sp9)) (Y := (Bool)))
private theorem fact435 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic74 _ _ _ Shared02.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact436 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h999 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h999
  have _h998 : Nonempty (sp9) := inferInstance
  have h1001 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1001
  have _h1000 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1001
    exact (inferInstance))
  propLogic115 _ _ _ _ _ fact317 Shared02.fact30 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp9)) (Y := (Bool)))
private theorem fact437 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact436 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact438 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic121 _ _ _ _ _ _ _ _ _ _ fact374 Shared02.fact35 fact344 Shared02.fact3 fact354 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp9)) (Y := (Bool)))
private theorem fact439 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact437 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact440 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic73 _ _ _ Shared02.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (sp9)) (Y := (Bool)))
private theorem fact441 : SecondCountableTopology (sp5) :=
  propLogic63 _ _ _ fact351 Shared02.fact34 («conditional_rule.sum-second-countable» (X := (sp9)) (Y := (Bool)))
private theorem fact442 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic64 _ _ _ fact359 («conditional_rule.sum-embeddable-in-real-line» (X := (sp9)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h1016 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h1011 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact441 fact442 h1016
  exact h1011
private theorem fact444 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic64 _ _ _ fact368 («conditional_rule.sum-dim-at-most-one» (X := (sp9)) (Y := (Bool)))
private theorem fact445 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact369 («conditional_rule.sum-finite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact446 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact370 («conditional_rule.sum-countable-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact447 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact371 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp9)) (Y := (Bool)))
private theorem fact448 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ fact372 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := (sp9)) (Y := (Bool)))
private theorem fact449 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ fact374 Shared02.fact35 («conditional_rule.sum-separable» (X := (sp9)) (Y := (Bool)))
private theorem fact450 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact158 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact451 : PreconnectedSpace (sp8) :=
  propLogic38 _ _ _ fact450 Shared01.fact118 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact452 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact451 Shared02.fact119 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact453 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic177 _ _ _ Shared02.fact142 Shared02.fact140 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact454 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h1039 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1039
  have h1040 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1040
  have _h1038 : Nonempty (sp8) := inferInstance
  have _h1041 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic62 _ _ _ fact453 («conditional_rule.product-path-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact455 : ¬(LocallyConnectedSpace (sp0)) :=
  have h1045 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1045
  have h1046 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1046
  have _h1044 : Nonempty (sp8) := inferInstance
  have _h1047 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic62 _ _ _ Shared02.fact123 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact456 : ¬(DiscreteTopology (sp8)) :=
  have _h1052 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic93 _ _ fact324 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact457 : ¬(Subsingleton (sp8)) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp8)))
private theorem fact458 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic92 _ _ _ fact457 Shared02.fact140 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact459 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact460 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h1060 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1061 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ fact314 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact461 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h1064 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1064
  have h1065 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1065
  have _h1063 : Nonempty (sp8) := inferInstance
  have _h1066 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact460 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact462 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h1070 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1071 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ fact316 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact463 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h1074 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1074
  have h1075 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1075
  have _h1073 : Nonempty (sp8) := inferInstance
  have _h1076 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact462 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact464 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h1080 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1081 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ fact318 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact465 : ¬(TotallySeparatedSpace (sp0)) :=
  have h1084 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1084
  have h1085 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1085
  have _h1083 : Nonempty (sp8) := inferInstance
  have _h1086 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact464 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1090 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1091 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ fact320 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact467 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h1094 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1094
  have h1095 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1095
  have _h1093 : Nonempty (sp8) := inferInstance
  have _h1096 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact466 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact468 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h1100 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1101 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic49 _ _ _ fact322 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact469 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h1104 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1104
  have h1105 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1105
  have _h1103 : Nonempty (sp8) := inferInstance
  have _h1106 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact468 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact470 : ¬(DiscreteTopology (sp0)) :=
  have _h1109 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic93 _ _ fact456 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact471 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h1113 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1114 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact326 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact472 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h1117 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1117
  have h1118 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1118
  have _h1116 : Nonempty (sp8) := inferInstance
  have _h1119 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact471 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact473 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic38 _ _ _ fact336 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact474 : BaireSpace (sp8) :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp8)))
private theorem fact475 : T1Space (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact169 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact476 : T1Space (sp8) :=
  propLogic38 _ _ _ fact475 Shared01.fact127 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact477 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic49 _ _ _ fact343 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact478 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h1133 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1133
  have h1134 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1134
  have _h1132 : Nonempty (sp8) := inferInstance
  have _h1135 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ fact474 fact476 fact477 Shared02.fact138 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact479 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic14 _ _ fact453 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact480 : ¬(ContractibleSpace (sp0)) :=
  propLogic62 _ _ _ fact479 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact481 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic114 _ _ _ Shared01.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact482 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic94 _ _ _ fact481 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact483 : ¬(CompactSpace (sp8)) :=
  have _h1147 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1148 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact113 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact484 : ¬(CompactSpace (sp0)) :=
  have h1151 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1151
  have h1152 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1152
  have _h1150 : Nonempty (sp8) := inferInstance
  have _h1153 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact483 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact485 : ¬(WeaklyLocallyCompactSpace (sp8)) :=
  have _h1158 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1159 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ _ Shared01.fact112 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact486 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h1162 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1162
  have h1163 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1163
  have _h1161 : Nonempty (sp8) := inferInstance
  have _h1164 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic64 _ _ _ fact485 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact487 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact486 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact488 : SigmaCompactSpace (sp8) :=
  propLogic38 _ _ _ fact333 Shared01.fact130 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact489 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact488 Shared02.fact136 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact490 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic55 _ _ _ fact339 Shared01.fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact491 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic69 _ _ _ fact490 Shared02.fact137 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact492 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic64 _ _ _ fact477 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact493 : T2Space (sp8) :=
  propLogic38 _ _ _ fact335 Shared01.fact126 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact494 : T2Space (sp0) :=
  propLogic1 _ _ _ fact493 Shared02.fact135 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact495 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic96 _ _ _ _ fact494 fact487 fact491 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact496 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact495 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact497 : SecondCountableTopology (sp8) :=
  propLogic38 _ _ _ fact350 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact498 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact497 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact499 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact473 Shared02.fact116 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact500 : BaireSpace (sp0) :=
  propLogic2 _ _ fact499 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact501 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic136 _ _ _ _ _ _ fact489 fact498 fact494 fact500 fact487 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact502 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact496 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact503 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h1199 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1200 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact356 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact504 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h1203 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1203
  have h1204 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1204
  have _h1202 : Nonempty (sp8) := inferInstance
  have _h1205 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact503 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact505 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h1209 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1209
  have h1210 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1210
  have _h1208 : Nonempty (sp8) := inferInstance
  have _h1211 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic210 _ _ _ _ _ Shared02.fact109 Shared02.fact134 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact506 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h1215 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1216 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic108 _ _ _ fact314 Shared01.fact137 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact507 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h1219 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1219
  have h1220 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1220
  have _h1218 : Nonempty (sp8) := inferInstance
  have _h1221 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact506 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact508 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  have _h1225 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1226 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact367 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact509 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h1229 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1229
  have h1230 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1230
  have _h1228 : Nonempty (sp8) := inferInstance
  have _h1231 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact508 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact510 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  have _h1235 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1236 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact366 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact511 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h1239 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1239
  have h1240 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1240
  have _h1238 : Nonempty (sp8) := inferInstance
  have _h1241 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact510 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact512 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  have _h1245 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1246 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact365 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact513 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h1249 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1249
  have h1250 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1250
  have _h1248 : Nonempty (sp8) := inferInstance
  have _h1251 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact512 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact514 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  have _h1255 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1256 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic58 _ _ _ fact364 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact515 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h1259 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1259
  have h1260 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1260
  have _h1258 : Nonempty (sp8) := inferInstance
  have _h1261 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic94 _ _ _ fact514 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact516 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic38 _ _ _ fact373 Shared01.fact141 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact517 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact516 Shared02.fact121 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact518 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact451 Shared03.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact519 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact177 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact520 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic38 _ _ _ fact519 Shared01.fact117 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact521 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic1 _ _ _ fact520 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact522 : ¬(LocallyConnectedSpace (sp2)) :=
  have h1277 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1277
  have h1278 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1278
  have _h1276 : Nonempty (sp8) := inferInstance
  have _h1279 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact523 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic92 _ _ _ fact457 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact524 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact523 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact525 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have h1287 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1287
  have h1288 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1288
  have _h1286 : Nonempty (sp8) := inferInstance
  have _h1289 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact526 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have h1293 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1293
  have h1294 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1294
  have _h1292 : Nonempty (sp8) := inferInstance
  have _h1295 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact527 : ¬(TotallySeparatedSpace (sp2)) :=
  have h1299 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1299
  have h1300 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1300
  have _h1298 : Nonempty (sp8) := inferInstance
  have _h1301 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h1305 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1305
  have h1306 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1306
  have _h1304 : Nonempty (sp8) := inferInstance
  have _h1307 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact529 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have h1311 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1311
  have h1312 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1312
  have _h1310 : Nonempty (sp8) := inferInstance
  have _h1313 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared03.fact38 («conditional_rule.product-scattered» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact530 : ¬(DiscreteTopology (sp2)) :=
  have _h1316 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic93 _ _ fact456 («conditional_rule.product-discrete-first-factor» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact531 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have h1320 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1320
  have h1321 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1321
  have _h1319 : Nonempty (sp8) := inferInstance
  have _h1322 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic73 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact532 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have h1326 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1326
  have h1327 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1327
  have _h1325 : Nonempty (sp8) := inferInstance
  have _h1328 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ fact474 fact476 fact477 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact533 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact534 : ContractibleSpace (sp8) :=
  propLogic52 _ _ _ fact338 fact533 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact535 : ContractibleSpace (sp2) :=
  propLogic63 _ _ _ fact534 Shared03.fact12 («conditional_rule.product-contractible» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact536 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic94 _ _ _ fact481 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact537 : ¬(CompactSpace (sp2)) :=
  have h1338 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1338
  have h1339 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1339
  have _h1337 : Nonempty (sp8) := inferInstance
  have _h1340 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ fact483 («conditional_rule.product-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact538 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  have h1345 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1345
  have h1346 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1346
  have _h1344 : Nonempty (sp8) := inferInstance
  have _h1347 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ fact485 («conditional_rule.product-weakly-locally-compact» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact539 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact538 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact540 : SigmaCompactSpace (sp2) :=
  propLogic1 _ _ _ fact488 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact541 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ fact490 Shared03.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact542 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic62 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact543 : T2Space (sp2) :=
  propLogic1 _ _ _ fact493 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact544 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic96 _ _ _ _ fact543 fact539 fact541 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h3 := h3))
private theorem fact545 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact544 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact546 : SecondCountableTopology (sp2) :=
  propLogic1 _ _ _ fact497 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact547 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic1 _ _ _ fact473 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact548 : BaireSpace (sp2) :=
  propLogic2 _ _ fact547 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp2)))
private theorem fact549 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic136 _ _ _ _ _ _ fact540 fact546 fact543 fact548 fact539 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact550 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact545 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact551 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have h1374 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1374
  have h1375 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1375
  have _h1373 : Nonempty (sp8) := inferInstance
  have _h1376 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic73 _ _ _ Shared03.fact37 («conditional_rule.product-rigid-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact552 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have h1380 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1380
  have h1381 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1381
  have _h1379 : Nonempty (sp8) := inferInstance
  have _h1382 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic210 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact553 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have h1386 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1386
  have h1387 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1387
  have _h1385 : Nonempty (sp8) := inferInstance
  have _h1388 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic92 _ _ _ fact460 Shared03.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact554 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have h1392 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1392
  have h1393 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1393
  have _h1391 : Nonempty (sp8) := inferInstance
  have _h1394 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic94 _ _ _ fact508 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact555 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  have h1398 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1398
  have h1399 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1399
  have _h1397 : Nonempty (sp8) := inferInstance
  have _h1400 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic94 _ _ _ fact510 («conditional_rule.product-finite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact556 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  have h1404 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1404
  have h1405 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1405
  have _h1403 : Nonempty (sp8) := inferInstance
  have _h1406 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic94 _ _ _ fact512 («conditional_rule.product-countable-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact557 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  have h1410 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1410
  have h1411 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1411
  have _h1409 : Nonempty (sp8) := inferInstance
  have _h1412 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic94 _ _ _ fact514 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact558 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic1 _ _ _ fact516 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp8)) (Y := (TopologyByExample.CombSpace)))
private theorem fact559 : LocallyConnectedSpace (sp8) :=
  propLogic38 _ _ _ fact308 Shared01.fact135 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact560 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact561 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic108 _ _ _ fact560 Shared01.fact128 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact562 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact561 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact563 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  have _h1425 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1426 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ fact337 fact475 fact343 Shared01.fact143 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact564 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ fact485 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp8)))
private theorem fact565 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic96 _ _ _ _ fact493 fact564 fact490 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact566 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact565 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact567 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic136 _ _ _ _ _ _ fact488 fact497 fact493 fact474 fact564 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact568 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact566 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact569 : CompactSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact148 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact570 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact571 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h1441 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1442 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic111 _ _ _ _ _ fact569 fact570 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact572 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic21 _ _ _ Shared01.fact132 Shared01.fact121 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact573 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared01.fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact574 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact400 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact575 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
private theorem fact576 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact574 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h1453 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * - 
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h1452 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic227 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared01.fact118 Shared01.fact141 Shared01.fact122 h1453
  exact h1452
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact0, fact1, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact16, fact19, fact20, fact6, fact21, fact22, fact24, fact27, fact30, fact37, fact41, fact44, fact45, fact55, fact56, fact60, fact63, fact62, fact68, fact70, fact74, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_true fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact19) (dec_false fact20) (dec_false fact6) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact27) (dec_true fact30) (dec_false fact37) (dec_false fact41) (dec_false fact44) (dec_false fact45) (dec_false fact55) (dec_false fact56) (dec_false fact60) (dec_false fact63) (dec_false fact62) (dec_true fact68) (dec_true fact70) (dec_true fact74) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact81, fact82⟩, realises72⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact83, fact84, fact85, fact86, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact87, fact96, fact97, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact110, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact87) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact110) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact116, fact117⟩, realises73⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact118, fact119, fact121, fact122, fact124, fact126, fact127, fact128, fact129, fact131, fact133, fact134, fact123, fact135, fact136, fact138, fact145, fact147, fact149, fact151, fact153, fact154, fact156, fact157, fact159, fact163, fact162, fact167, fact169, fact171, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false fact118) (dec_false fact119) (dec_false fact121) (dec_false fact122) (dec_false fact124) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_false fact123) (dec_false fact135) (dec_false fact136) (dec_false fact138) (dec_true fact145) (dec_true fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_false fact163) (dec_false fact162) (dec_true fact167) (dec_true fact169) (dec_true fact171) (dec_true fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact178, fact179⟩, realises74⟩
-- 0000010000000000110100000001111: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact180, fact181, fact182, fact183, fact185, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact184, fact197, fact198, fact200, fact208, fact211, fact212, fact214, fact218, fact219, fact228, fact229, fact230, fact233, fact232, fact236, fact239, fact242, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  Core.mk_realises 2013986848 (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact184) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_true fact208) (dec_true fact211) (dec_false fact212) (dec_true fact214) (dec_false fact218) (dec_false fact219) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact233) (dec_false fact232) (dec_true fact236) (dec_true fact239) (dec_true fact242) (dec_true fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986848 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact252, fact255⟩, realises75⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact262, fact264, fact266, fact277, fact279, fact263, fact280, fact281, fact282, fact283, fact260, fact284, fact278, fact285, fact286, fact267, fact289, fact290, fact291, fact259, fact292, fact293, fact294, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact262) (dec_false fact264) (dec_false fact266) (dec_false fact277) (dec_false fact279) (dec_true fact263) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact260) (dec_false fact284) (dec_false fact278) (dec_false fact285) (dec_false fact286) (dec_true fact267) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_true fact259) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact304, fact305⟩, realises77⟩
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact306, fact307, fact309, fact310, fact313, fact315, fact317, fact319, fact321, fact323, fact325, fact327, fact312, fact328, fact329, fact330, fact332, fact334, fact340, fact344, fact348, fact349, fact354, fact355, fact357, fact360, fact359, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact306) (dec_false fact307) (dec_true fact309) (dec_false fact310) (dec_false fact313) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact327) (dec_false fact312) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_true fact334) (dec_false fact340) (dec_false fact344) (dec_false fact348) (dec_false fact349) (dec_false fact354) (dec_false fact355) (dec_false fact357) (dec_false fact360) (dec_false fact359) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact372, fact374⟩, realises109⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact392, fact393, fact394, fact395, fact397, fact387, fact398, fact399, fact401, fact402, fact403, fact404, fact405, fact408, fact407, fact391, fact409, fact410, fact412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact397) (dec_true fact387) (dec_false fact398) (dec_false fact399) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact408) (dec_false fact407) (dec_false fact391) (dec_true fact409) (dec_true fact410) (dec_true fact412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact413, fact414⟩, realises111⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact415, fact416, fact417, fact418, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact419, fact428, fact429, fact430, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact443, fact442, fact444, fact445, fact446, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact419) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact443) (dec_false fact442) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact448, fact449⟩, realises112⟩
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact452, fact454, fact455, fact458, fact459, fact461, fact463, fact465, fact467, fact469, fact470, fact472, fact478, fact480, fact482, fact484, fact487, fact489, fact491, fact492, fact495, fact496, fact501, fact502, fact504, fact505, fact507, fact509, fact511, fact513, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact452) (dec_false fact454) (dec_false fact455) (dec_false fact458) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact465) (dec_false fact467) (dec_false fact469) (dec_false fact470) (dec_false fact472) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact484) (dec_false fact487) (dec_true fact489) (dec_false fact491) (dec_false fact492) (dec_false fact495) (dec_false fact496) (dec_false fact501) (dec_false fact502) (dec_false fact504) (dec_false fact505) (dec_false fact507) (dec_false fact509) (dec_false fact511) (dec_false fact513) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact499, fact517⟩, realises152⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact518, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact535, fact536, fact537, fact539, fact540, fact541, fact542, fact544, fact545, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact518) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact544) (dec_false fact545) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact547, fact558⟩, realises162⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨fact451, fact520, fact559, fact561, fact562, fact460, fact462, fact464, fact466, fact468, fact456, fact471, fact563, fact534, fact481, fact483, fact564, fact488, fact490, fact477, fact565, fact566, fact567, fact568, fact503, fact571, fact506, fact508, fact510, fact512, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true fact451) (dec_true fact520) (dec_true fact559) (dec_false fact561) (dec_false fact562) (dec_false fact460) (dec_false fact462) (dec_false fact464) (dec_false fact466) (dec_false fact468) (dec_false fact456) (dec_false fact471) (dec_false fact563) (dec_true fact534) (dec_false fact481) (dec_false fact483) (dec_false fact564) (dec_true fact488) (dec_false fact490) (dec_false fact477) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact503) (dec_false fact571) (dec_false fact506) (dec_false fact508) (dec_false fact510) (dec_false fact512) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact473, fact516⟩, realises174⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared01.fact118, Shared01.fact117, Shared01.fact135, fact572, fact573, Shared01.fact137, Shared01.fact143, Shared01.fact144, Shared01.fact146, Shared01.fact140, Shared01.fact121, Shared01.fact138, Shared01.fact125, fact533, Shared01.fact124, Shared01.fact113, Shared01.fact133, Shared01.fact130, Shared01.fact136, Shared01.fact129, fact400, fact574, fact575, fact576, Shared01.fact139, fact577, Shared01.fact122, Shared01.fact120, Shared01.fact123, Shared01.fact119, Shared01.fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared01.fact118) (dec_true Shared01.fact117) (dec_true Shared01.fact135) (dec_false fact572) (dec_false fact573) (dec_false Shared01.fact137) (dec_false Shared01.fact143) (dec_false Shared01.fact144) (dec_false Shared01.fact146) (dec_false Shared01.fact140) (dec_false Shared01.fact121) (dec_false Shared01.fact138) (dec_false Shared01.fact125) (dec_true fact533) (dec_false Shared01.fact124) (dec_false Shared01.fact113) (dec_false Shared01.fact133) (dec_true Shared01.fact130) (dec_false Shared01.fact136) (dec_false Shared01.fact129) (dec_false fact400) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false Shared01.fact139) (dec_false fact577) (dec_false Shared01.fact122) (dec_false Shared01.fact120) (dec_true Shared01.fact123) (dec_true Shared01.fact119) (dec_true Shared01.fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared01.fact110, Shared01.fact141⟩, realises175⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
