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
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
import TopologyByExample.Theorems.SineCurveArcs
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)
private noncomputable abbrev sp2 := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp3 := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev sp4 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp5 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℕ → ℝ) ⊕ (unitInterval)
private theorem fact0 : ¬(PreconnectedSpace (sp3)) :=
  have h3 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h3
  have h4 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h4
  have _h2 : Nonempty (Circle × Circle) := inferInstance
  have _h5 : Nonempty (ℕ → Bool) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h9 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h9
  have h10 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h10
  have _h8 : Nonempty (Circle × Circle) := inferInstance
  have _h11 : Nonempty (ℕ → Bool) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic64 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic66 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h25 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h26 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h31 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h32 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact12 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h37 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h38 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic66 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact14 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h43 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h44 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic64 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact19 : ¬(DiscreteTopology (sp3)) :=
  propLogic64 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h57 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h58 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic207 _ _ Shared00.fact39 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic66 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact22 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact24 : CompactSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact3 Shared00.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact25 : CompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact40 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact26 : CompactSpace (sp3) :=
  propLogic65 _ _ _ fact24 fact25 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact27 : RegularSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact14 Shared00.fact14 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact28 : RegularSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact29 : RegularSpace (sp3) :=
  propLogic65 _ _ _ fact27 fact28 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact30 : WeaklyLocallyCompactSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact5 Shared00.fact5 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact31 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact32 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic65 _ _ _ fact30 fact31 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact33 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact29 fact32 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact34 : SigmaCompactSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact13 Shared00.fact13 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact35 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact36 : SigmaCompactSpace (sp3) :=
  propLogic65 _ _ _ fact34 fact35 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact37 : T2Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact38 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact37 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact39 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact40 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact41 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic89 _ _ _ _ _ fact37 fact39 fact35 fact40 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact42 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact41 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic199 _ _ Shared00.fact32 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact44 fact18 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic71 _ _ _ fact43 fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact47 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact37 Shared00.fact37 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h113 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h113
  have h114 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h114
  have _h112 : Nonempty (Circle × Circle) := inferInstance
  have _h115 : Nonempty (ℕ → Bool) := inferInstance
  propLogic247 _ _ _ fact47 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact50 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact51 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact78 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact52 : SecondCountableTopology (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact53 : T1Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact54 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h127 : Nonempty (ℕ → Bool) := inferInstance
  propLogic91 _ _ _ _ _ _ fact25 fact51 fact52 fact53 fact45 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact55 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact50 fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact51 fact38 fact52 fact18 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic74 _ _ _ fact57 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact59 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h139 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic248 _ _ _ Shared00.fact3 Shared00.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact60 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic105 _ _ _ _ _ fact24 fact25 fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic66 _ _ _ fact61 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic66 _ _ _ fact63 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact65 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact66 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact67 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact68 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact69 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact65 fact68 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact70 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact23 Shared00.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact72 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact70 fact71 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact73 : SecondCountableTopology (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact22 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact74 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic249 _ _ _ _ _ Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact22 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact75 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact76 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic13 _ _ _ _ fact73 fact75 fact70 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact77 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h169 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h168 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact77 h169
    exact h168
private theorem fact79 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact52 fact78 fact71 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact80 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact76 fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact6 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic65 _ _ _ fact81 fact38 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact83 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact42 Shared00.fact42 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact84 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact85 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic65 _ _ _ fact83 fact84 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact86 : ¬(PreconnectedSpace (sp2)) :=
  have h185 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h185
  have h186 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h186
  have h184 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h184
  have _h183 : Nonempty (sp3) := inferInstance
  have h188 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h188
  have _h187 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h188
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h193 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h193
  have h194 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h194
  have h192 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h192
  have _h191 : Nonempty (sp3) := inferInstance
  have h196 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h196
  have _h195 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h196
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact88 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic66 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact89 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic66 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact93 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic66 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic66 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact97 : ¬(DiscreteTopology (sp2)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact99 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact100 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact86 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact101 : CompactSpace (sp2) :=
  propLogic65 _ _ _ fact26 Shared02.fact40 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact102 : RegularSpace (sp2) :=
  propLogic65 _ _ _ fact29 Shared02.fact66 («conditional_rule.sum-regular» (X := (sp3)) (Y := (Bool)))
private theorem fact103 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic65 _ _ _ fact32 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact104 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact105 : SigmaCompactSpace (sp2) :=
  propLogic65 _ _ _ fact36 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact106 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic64 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact107 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic75 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h241 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h241
  have h242 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h242
  have h240 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h240
  have _h239 : Nonempty (sp3) := inferInstance
  have h244 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h244
  have _h243 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h244
    exact (inferInstance))
  propLogic76 _ _ _ fact3 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact110 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact55 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact112 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic74 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact113 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic105 _ _ _ _ _ fact26 Shared02.fact40 fact60 («conditional_rule.sum-linearly-orderable-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic66 _ _ _ fact62 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic66 _ _ _ fact64 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact116 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic65 _ _ _ fact69 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact117 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic65 _ _ _ fact72 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact118 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic65 _ _ _ fact80 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic65 _ _ _ fact82 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact120 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ fact85 Shared02.fact69 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact121 : ¬(PreconnectedSpace (sp6)) :=
  have _h271 : Nonempty (ℕ → ℝ) := inferInstance
  have _h272 : Nonempty unitInterval := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact122 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h275 : Nonempty (ℕ → ℝ) := inferInstance
  have _h276 : Nonempty unitInterval := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact123 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic127 _ _ _ Shared03.fact126 Shared03.fact109 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact124 : LocallyConnectedSpace (sp6) :=
  propLogic54 _ _ _ fact123 Shared01.fact175 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact126 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact127 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic51 _ _ _ fact126 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact128 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact127 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact129 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic130 _ _ Shared03.fact138 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic51 _ _ _ fact129 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact131 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic130 _ _ Shared03.fact137 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact132 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic51 _ _ _ fact131 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact133 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic130 _ _ Shared03.fact139 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic51 _ _ _ fact133 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact135 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic130 _ _ Shared03.fact142 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact136 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic51 _ _ _ fact135 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact137 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic56 _ _ Shared03.fact114 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact138 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic51 _ _ _ fact137 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact139 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic56 _ _ Shared03.fact114 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact140 : ¬(DiscreteTopology (sp6)) :=
  propLogic51 _ _ _ fact139 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact141 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact142 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic51 _ _ _ fact141 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact143 : ¬(ContractibleSpace (sp6)) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic8 _ _ fact121 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact145 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic130 _ _ Shared03.fact102 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact146 : ¬(CompactSpace (sp6)) :=
  propLogic51 _ _ _ fact145 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact147 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic68 _ _ Shared03.fact102 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact148 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic51 _ _ _ fact147 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact149 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact150 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic68 _ _ Shared03.fact102 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact151 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic52 _ _ _ Shared01.fact177 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact153 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic70 _ _ fact153 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact155 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic57 _ _ _ fact154 Shared01.fact172 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact156 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact157 : LocallyCompactSpace unitInterval :=
  propLogic1 _ _ _ Shared01.fact153 Shared01.fact155 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact158 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h345 : Nonempty (ℕ → ℝ) := inferInstance
  have _h346 : Nonempty unitInterval := inferInstance
  propLogic250 _ _ _ _ _ fact156 fact157 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact160 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic134 _ _ Shared03.fact133 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic135 _ _ _ _ _ _ _ _ _ _ fact160 Shared01.fact184 fact153 fact157 Shared01.fact162 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact162 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact163 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
private theorem fact164 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ fact163 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
private theorem fact165 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic60 _ _ _ fact164 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact166 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic134 _ _ Shared03.fact134 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact167 : SecondCountableTopology (sp6) :=
  propLogic54 _ _ _ fact166 Shared01.fact183 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact168 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h367 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h360 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact167 fact169 h367
  exact h360
private theorem fact171 : RegularSpace (ℕ → ℝ) :=
  propLogic134 _ _ Shared03.fact130 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact172 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic134 _ _ Shared03.fact127 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact173 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact174 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact175 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact176 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic42 _ _ _ _ fact166 fact174 fact175 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact177 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic43 _ _ _ _ fact166 fact171 fact176 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact178 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact179 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic51 _ _ _ fact178 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact180 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic51 _ _ _ fact177 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact181 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact182 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic51 _ _ _ fact175 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic134 _ _ Shared03.fact103 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic54 _ _ _ fact183 Shared01.fact156 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact185 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic54 _ _ _ fact160 Shared01.fact184 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact186 : ¬(PreconnectedSpace (sp4)) :=
  have h398 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h398
  have _h397 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h398
    exact (inferInstance))
  have h400 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h400
  have h401 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h401
  have _h399 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ Shared02.fact45 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h405 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h405
  have _h404 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h405
    exact (inferInstance))
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have h408 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h408
  have _h406 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ Shared02.fact46 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact188 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact62 fact47 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact189 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact190 : ¬(Subsingleton (Circle × Circle)) :=
  have h415 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h415
  have h416 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h416
  have _h414 : Nonempty (Circle × Circle) := inferInstance
  propLogic8 _ _ fact189 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic95 _ _ _ Shared02.fact44 fact190 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact192 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact191 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h423 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h423
  have _h422 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h423
    exact (inferInstance))
  have h425 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h425
  have h426 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h426
  have _h424 : Nonempty (Circle × Circle) := inferInstance
  propLogic64 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h430 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h430
  have _h429 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h430
    exact (inferInstance))
  have h432 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h432
  have h433 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h433
  have _h431 : Nonempty (Circle × Circle) := inferInstance
  propLogic64 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp4)) :=
  have h437 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h437
  have _h436 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h437
    exact (inferInstance))
  have h439 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h439
  have h440 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h440
  have _h438 : Nonempty (Circle × Circle) := inferInstance
  propLogic64 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h444 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h444
  have _h443 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h444
    exact (inferInstance))
  have h446 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h446
  have h447 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h447
  have _h445 : Nonempty (Circle × Circle) := inferInstance
  propLogic64 _ _ _ fact14 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h451 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h452 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact41 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h455 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h455
  have _h454 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h455
    exact (inferInstance))
  have h457 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h457
  have h458 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h458
  have _h456 : Nonempty (Circle × Circle) := inferInstance
  propLogic64 _ _ _ fact197 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact199 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h462 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic106 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact200 : ¬(DiscreteTopology (sp4)) :=
  have h465 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h465
  have _h464 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h465
    exact (inferInstance))
  propLogic96 _ _ fact199 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h469 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h469
  have _h468 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h469
    exact (inferInstance))
  have h471 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h471
  have h472 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h472
  have _h470 : Nonempty (Circle × Circle) := inferInstance
  propLogic74 _ _ _ fact20 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact202 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact70 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact203 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact66 fact27 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact204 : T1Space (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact16 Shared00.fact16 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact205 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared02.fact73 fact204 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact206 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h485 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h485
  have _h484 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h485
    exact (inferInstance))
  have h487 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h487
  have h488 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h488
  have _h486 : Nonempty (Circle × Circle) := inferInstance
  propLogic74 _ _ _ fact63 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic46 _ _ _ _ _ fact202 fact203 fact205 fact206 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact208 : ¬(ContractibleSpace (sp4)) :=
  propLogic66 _ _ _ Shared02.fact47 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact209 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic97 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact210 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact40 fact24 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact211 : LocallyCompactSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact35 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact212 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact61 fact211 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact213 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic201 _ _ Shared00.fact38 Shared00.fact38 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact214 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact63 fact213 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact215 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic64 _ _ _ fact43 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact216 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact31 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact217 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact59 fact216 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact218 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact219 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact220 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact39 fact219 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact221 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic230 _ _ _ _ _ Shared02.fact36 fact50 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact222 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic1 _ _ _ Shared02.fact33 fact218 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact223 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h521 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h521
  have _h520 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h521
    exact (inferInstance))
  have h523 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h523
  have h524 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h524
  have _h522 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared02.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact224 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h528 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h528
  have _h527 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h528
    exact (inferInstance))
  have h530 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h530
  have h531 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h531
  have _h529 : Nonempty (Circle × Circle) := inferInstance
  propLogic213 _ _ _ _ _ fact24 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact225 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h535 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h535
  have _h534 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h535
    exact (inferInstance))
  have h537 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h537
  have h538 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h538
  have _h536 : Nonempty (Circle × Circle) := inferInstance
  propLogic74 _ _ _ fact61 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact226 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic231 _ _ _ _ _ _ _ _ Shared02.fact36 fact65 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact227 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact51 fact70 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact228 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared02.fact68 fact73 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact229 : CompletelyNormalSpace (sp4) :=
  have h549 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h549
  have _h548 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h549
    exact (inferInstance))
  propLogic62 _ _ _ Shared02.fact36 fact75 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic13 _ _ _ _ fact228 fact229 fact227 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact37 fact81 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact232 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact69 fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact233 : ¬(PreconnectedSpace (sp5)) :=
  have h558 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h558
  have h559 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h559
  have _h557 : Nonempty (Circle × Circle) := inferInstance
  have h561 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h561
  have _h560 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h561
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h565 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h565
  have h566 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h566
  have _h564 : Nonempty (Circle × Circle) := inferInstance
  have h568 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h568
  have _h567 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h568
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : LocallyConnectedSpace (sp5) :=
  propLogic54 _ _ _ fact47 Shared02.fact62 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact237 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic51 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact237 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact239 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic51 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic51 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic51 _ _ _ fact197 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : ¬(DiscreteTopology (sp5)) :=
  propLogic51 _ _ _ fact199 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic51 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact246 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact247 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact233 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact248 : CompactSpace (sp5) :=
  propLogic54 _ _ _ fact24 Shared02.fact40 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact249 : RegularSpace (sp5) :=
  propLogic54 _ _ _ fact27 Shared02.fact66 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact250 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic54 _ _ _ fact30 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact251 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact252 : SigmaCompactSpace (sp5) :=
  propLogic54 _ _ _ fact34 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact254 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic92 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h612 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h612
  have h613 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h613
  have _h611 : Nonempty (Circle × Circle) := inferInstance
  have h615 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h615
  have _h614 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h615
    exact (inferInstance))
  propLogic107 _ _ _ _ _ fact10 Shared02.fact64 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact257 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic31 _ _ _ fact50 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact259 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic117 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact260 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ fact24 Shared02.fact40 fact59 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic51 _ _ _ fact61 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic51 _ _ _ fact63 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact263 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic54 _ _ _ fact65 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact264 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic54 _ _ _ fact70 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic54 _ _ _ fact76 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic54 _ _ _ fact81 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact267 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic54 _ _ _ fact83 Shared02.fact69 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact268 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact268 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact270 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact271 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact272 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact273 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact274 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact273 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact276 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact277 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact276 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact278 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact279 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact280 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact281 : T0Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact282 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic20 _ _ _ fact281 fact277 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact284 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact283 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact285 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic11 _ _ _ fact270 fact284 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact286 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact287 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact288 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact289 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact290 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact268 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact291 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact292 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact293 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact294 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact293 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact295 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact292 fact294 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact296 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact293 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact297 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact292 fact294 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact298 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact299 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h687 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  propLogic8 _ _ fact298 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic22 _ _ _ _ _ fact279 fact297 fact296 fact299 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact303 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact304 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact305 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact306 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact308 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact309 : LindelofSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact310 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic23 _ _ _ fact278 fact309 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact311 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ _ fact278 fact310 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h708 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h707 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact305 h708
    exact h707
private theorem fact313 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic13 _ _ _ _ fact311 fact312 fact308 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact314 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact278 fact294 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact315 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact316 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact317 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact318 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact319 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact320 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact321 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact322 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic19 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact323 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact322 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact324 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact325 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact324 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact326 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact316 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact327 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic17 _ _ _ fact315 fact326 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact328 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ _ fact319 fact327 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact329 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact330 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact331 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact321 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact332 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact333 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact316 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact334 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact335 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact336 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact337 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact338 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact339 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic16 _ _ _ _ _ fact320 fact338 fact337 fact334 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact340 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact341 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact330 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact342 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact315 fact340 fact341 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact343 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact344 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact345 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact346 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic23 _ _ _ fact319 fact345 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact347 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ _ fact319 fact346 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact348 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic41 _ _ _ _ _ fact315 fact347 fact338 fact343 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact349 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact344 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact350 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h763 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h762 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact315 fact317 h763
  exact h762
private theorem fact352 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact353 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact354 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact337 fact353 fact340 fact332 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact355 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact356 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ _ fact355 fact347 fact353 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact357 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact358 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact359 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic13 _ _ _ _ fact347 fact358 fact356 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact360 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact160 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact361 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact360 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact362 : PreconnectedSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact363 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact361 fact362 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact364 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact363 Shared03.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact365 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact178 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact366 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact365 Shared03.fact69 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact367 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact368 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact369 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact368 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact370 : ¬(LocallyConnectedSpace (sp0)) :=
  have h801 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h801
  have h802 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h802
  have h800 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h800
  have h804 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h804
  have h805 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h805
  have h803 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h803
  have _h799 : Nonempty (sp1) := inferInstance
  have _h806 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact371 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact372 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h814 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic96 _ _ fact371 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact373 : ¬(DiscreteTopology (sp1)) :=
  have h817 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h817
  have h818 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h818
  have _h816 : Nonempty (Circle × Circle) := inferInstance
  propLogic96 _ _ fact372 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact374 : ¬(Subsingleton (sp1)) :=
  propLogic8 _ _ fact373 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact375 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic95 _ _ _ fact374 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact376 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact375 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact377 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h827 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h827
  have h828 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h828
  have h826 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h826
  have h830 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h830
  have h831 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h831
  have h829 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h829
  have _h825 : Nonempty (sp1) := inferInstance
  have _h832 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact378 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h837 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h837
  have h838 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h838
  have h836 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h836
  have h840 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h840
  have h841 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h841
  have h839 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h839
  have _h835 : Nonempty (sp1) := inferInstance
  have _h842 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact379 : ¬(TotallySeparatedSpace (sp0)) :=
  have h847 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h847
  have h848 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h848
  have h846 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h846
  have h850 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h850
  have h851 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h851
  have h849 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h849
  have _h845 : Nonempty (sp1) := inferInstance
  have _h852 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h857 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h857
  have h858 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h858
  have h856 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h856
  have h860 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h860
  have h861 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h861
  have h859 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h859
  have _h855 : Nonempty (sp1) := inferInstance
  have _h862 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact381 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h867 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h867
  have h868 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h868
  have h866 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h866
  have h870 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h870
  have h871 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h871
  have h869 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h869
  have _h865 : Nonempty (sp1) := inferInstance
  have _h872 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic64 _ _ _ Shared03.fact38 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact382 : ¬(DiscreteTopology (sp0)) :=
  have _h875 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic96 _ _ fact373 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact383 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h880 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h880
  have h881 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h881
  have h879 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h879
  have h883 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h883
  have h884 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h884
  have h882 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h882
  have _h878 : Nonempty (sp1) := inferInstance
  have _h885 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic74 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact156 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact384 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact386 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ fact385 fact81 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact387 : BaireSpace (sp1) :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact388 : T1Space (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact170 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact389 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact388 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact390 : T1Space (sp1) :=
  propLogic1 _ _ _ fact389 fact204 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact391 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact392 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact393 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic10 _ _ _ fact392 fact371 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact394 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic51 _ _ _ fact393 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact395 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic66 _ _ _ fact394 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact396 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h912 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h912
  have h913 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h913
  have h911 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h911
  have h915 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h915
  have h916 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h916
  have h914 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h914
  have _h910 : Nonempty (sp1) := inferInstance
  have _h917 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ _ _ fact387 fact390 fact395 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact397 : ¬(ContractibleSpace (sp1)) :=
  propLogic64 _ _ _ fact189 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact398 : ¬(ContractibleSpace (sp0)) :=
  propLogic66 _ _ _ fact397 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact399 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic117 _ _ _ Shared03.fact76 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic97 _ _ _ fact399 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact401 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic97 _ _ _ fact400 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact402 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h932 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h933 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic52 _ _ _ Shared03.fact65 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact403 : ¬(CompactSpace (sp1)) :=
  have h936 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h936
  have h937 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h937
  have _h935 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h939 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h939
  have h940 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h940
  have _h938 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact402 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact404 : ¬(CompactSpace (sp0)) :=
  have h944 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h944
  have h945 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h945
  have h943 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h943
  have h947 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h947
  have h948 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h948
  have h946 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h946
  have _h942 : Nonempty (sp1) := inferInstance
  have _h949 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ fact403 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact405 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h955 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h956 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic52 _ _ _ Shared03.fact64 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact406 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have h959 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h959
  have h960 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h960
  have _h958 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h962 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h962
  have h963 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h963
  have _h961 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact405 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact407 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h967 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h967
  have h968 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h968
  have h966 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h966
  have h970 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h970
  have h971 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h971
  have h969 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h969
  have _h965 : Nonempty (sp1) := inferInstance
  have _h972 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ fact406 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact408 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic7 _ _ fact407 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact409 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic55 _ _ Shared01.fact150 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact410 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact409 Shared03.fact82 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact411 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ fact410 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact412 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact411 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact413 : T2Space (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact169 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact414 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact415 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact416 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact413 fact414 fact409 fact415 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact417 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic57 _ _ _ fact416 Shared03.fact88 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact418 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic71 _ _ _ fact417 fact213 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact419 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic71 _ _ _ fact418 Shared03.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact420 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic64 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact421 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact413 Shared03.fact78 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact422 : T2Space (Circle × Circle) :=
  propLogic219 _ _ Shared00.fact15 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact423 : T2Space (sp1) :=
  propLogic1 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact424 : T2Space (sp0) :=
  propLogic1 _ _ _ fact423 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic99 _ _ _ _ fact424 fact408 fact419 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact427 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact183 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact428 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact427 Shared03.fact94 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact429 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ fact428 fact73 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact430 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact429 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact431 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact386 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact432 : BaireSpace (sp0) :=
  propLogic2 _ _ fact431 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact433 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic139 _ _ _ _ _ _ fact412 fact430 fact424 fact432 fact408 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact434 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact435 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h1028 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1028
  have h1029 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1029
  have h1027 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1027
  have h1031 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1031
  have h1032 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1032
  have h1030 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1030
  have _h1026 : Nonempty (sp1) := inferInstance
  have _h1033 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic74 _ _ _ Shared03.fact37 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact436 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h1038 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1038
  have h1039 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1039
  have h1037 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1037
  have h1041 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1041
  have h1042 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1042
  have h1040 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1040
  have _h1036 : Nonempty (sp1) := inferInstance
  have _h1043 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic213 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact437 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact438 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1050 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1051 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ fact437 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact439 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h1054 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1054
  have h1055 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1055
  have _h1053 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1057 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1057
  have h1058 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1058
  have _h1056 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact438 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact440 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h1062 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1062
  have h1063 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1063
  have h1061 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1061
  have h1065 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1065
  have h1066 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1066
  have h1064 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1064
  have _h1060 : Nonempty (sp1) := inferInstance
  have _h1067 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic95 _ _ _ fact439 Shared03.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact441 : RegularSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact153 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact442 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact152 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact443 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact444 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact445 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact446 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact427 fact444 fact445 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact447 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact427 fact441 fact446 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact448 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact447 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact449 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1086 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1087 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact448 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact450 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h1090 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1090
  have h1091 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1091
  have _h1089 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1093 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1093
  have h1094 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1094
  have _h1092 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact449 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact451 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h1098 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1098
  have h1099 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1099
  have h1097 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1097
  have h1101 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1101
  have h1102 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1102
  have h1100 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1100
  have _h1096 : Nonempty (sp1) := inferInstance
  have _h1103 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact450 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact452 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1108 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1109 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact447 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact453 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h1112 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1112
  have h1113 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1113
  have _h1111 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1115 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1115
  have h1116 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1116
  have _h1114 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact452 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact454 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h1120 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1120
  have h1121 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1121
  have h1119 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1119
  have h1123 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1123
  have h1124 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1124
  have h1122 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1122
  have _h1118 : Nonempty (sp1) := inferInstance
  have _h1125 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact453 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact455 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1130 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1131 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact446 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact456 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h1134 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1134
  have h1135 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1135
  have _h1133 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1137 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1137
  have h1138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1138
  have _h1136 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact455 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact457 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h1142 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1142
  have h1143 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1143
  have h1141 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1141
  have h1145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1145
  have h1146 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1146
  have h1144 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1144
  have _h1140 : Nonempty (sp1) := inferInstance
  have _h1147 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact456 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact458 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1152 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1153 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact445 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact459 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h1156 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1156
  have h1157 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1157
  have _h1155 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1159 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1159
  have h1160 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1160
  have _h1158 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact458 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact460 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h1164 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1164
  have h1165 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1165
  have h1163 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h1163
  have h1167 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1167
  have h1168 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1168
  have h1166 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h1166
  have _h1162 : Nonempty (sp1) := inferInstance
  have _h1169 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact459 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact461 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact184 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact462 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact461 Shared03.fact93 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact463 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ fact462 fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact464 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact463 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact465 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact466 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact467 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact468 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact469 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact470 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
private theorem fact471 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1185 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic8 _ _ fact470 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact472 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact467 fact471 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact473 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact472 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact474 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic20 _ _ _ fact468 fact471 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact475 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact469 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact476 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact466 fact475 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact477 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact476 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact478 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact469 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact479 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact478 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact480 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact466 fact479 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact481 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact467 fact471 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact482 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact474 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact483 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact484 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact485 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact486 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact487 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact488 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact489 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ _ fact487 fact488 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact490 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact491 : T2Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact492 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact493 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic16 _ _ _ _ _ fact491 fact492 fact490 fact465 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact494 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact491 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact495 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic15 _ _ _ _ fact466 fact494 fact471 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact496 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact497 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact496 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact498 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact499 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic23 _ _ _ fact486 fact498 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact500 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic24 _ _ _ _ _ _ fact485 fact499 fact466 fact489 fact469 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact501 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact497 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact502 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h1239 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * - 
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h1238 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact466 fact469 h1239
  exact h1238
private theorem fact504 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact505 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ _ _ fact490 fact487 fact494 fact483 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact506 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact507 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact508 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact509 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact507 fact508 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact510 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ _ fact506 fact509 fact487 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact511 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact512 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact511 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact513 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic13 _ _ _ _ fact509 fact512 fact510 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact514 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic194 _ _ _ Shared01.fact175 Shared01.fact160 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact515 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic31 _ _ _ fact514 Shared03.fact87 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact516 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ fact515 fact47 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact517 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic8 _ _ fact372 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact518 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic95 _ _ _ fact517 fact190 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact519 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact518 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact520 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact521 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1274 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1275 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ fact520 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact522 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h1278 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1278
  have h1279 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1279
  have _h1277 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1281 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1281
  have h1282 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1282
  have _h1280 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact521 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact523 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact524 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1288 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1289 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ fact523 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact525 : ¬(TotallySeparatedSpace (sp1)) :=
  have h1292 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1292
  have h1293 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1293
  have _h1291 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1295 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1295
  have h1296 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1296
  have _h1294 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact524 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact526 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact527 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1302 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1303 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ fact526 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h1306 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1306
  have h1307 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1307
  have _h1305 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1309 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1309
  have h1310 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1310
  have _h1308 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact527 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact529 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact530 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1316 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1317 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic51 _ _ _ fact529 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact531 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h1320 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1320
  have h1321 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1321
  have _h1319 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1323 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1323
  have h1324 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1324
  have _h1322 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact530 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact532 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact437 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact533 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1330 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1331 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact532 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact534 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h1334 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1334
  have h1335 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1335
  have _h1333 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1337 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1337
  have h1338 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1338
  have _h1336 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact533 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact535 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact536 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h1344 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1344
  have h1345 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1345
  have _h1343 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1347 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1347
  have h1348 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1348
  have _h1346 : Nonempty (Circle × Circle) := inferInstance
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ _ _ fact535 fact389 fact394 fact10 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact537 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact538 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic99 _ _ _ _ fact423 fact537 fact418 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact539 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact538 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact540 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic139 _ _ _ _ _ _ fact411 fact429 fact423 fact387 fact537 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact541 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact539 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact542 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact543 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h1362 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h1363 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ fact542 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact544 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h1366 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1366
  have h1367 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1367
  have _h1365 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1369 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1369
  have h1370 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1370
  have _h1368 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ fact543 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact545 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h1374 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1374
  have h1375 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1375
  have _h1373 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1377 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1377
  have h1378 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1378
  have _h1376 : Nonempty (Circle × Circle) := inferInstance
  propLogic213 _ _ _ _ _ fact24 fact59 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact546 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h1382 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1382
  have h1383 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1383
  have _h1381 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1385 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1385
  have h1386 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1386
  have _h1384 : Nonempty (Circle × Circle) := inferInstance
  propLogic95 _ _ _ fact438 fact8 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact547 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic227 _ _ Shared00.fact29 Shared00.fact29 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact548 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact549 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic207 _ _ Shared00.fact30 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact550 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h1395 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1396 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic207 _ _ Shared00.fact40 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact551 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic21 _ _ _ Shared01.fact173 Shared01.fact166 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact552 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic8 _ _ fact551 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact553 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact554 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic7 _ _ fact553 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact555 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic7 _ _ fact554 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact26, fact33, fact36, fact42, fact46, fact48, fact49, fact55, fact56, fact58, fact60, fact62, fact64, fact69, fact72, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_true fact26) (dec_true fact33) (dec_true fact36) (dec_false fact42) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_true fact55) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_true fact69) (dec_true fact72) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact82, fact85⟩, realises41⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact86, fact87, fact88, fact89, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact90, fact99, fact100, fact101, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact90) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact119, fact120⟩, realises48⟩
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact121, fact122, fact124, fact125, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact127, fact143, fact144, fact146, fact149, fact151, fact152, fact155, fact158, fact159, fact161, fact162, fact165, fact170, fact169, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_false fact125) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact127) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact155) (dec_false fact158) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact170) (dec_false fact169) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact184, fact185⟩, realises102⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact186, fact187, fact188, fact191, fact192, fact193, fact194, fact195, fact196, fact198, fact200, fact201, fact207, fact208, fact209, fact210, fact212, fact202, fact214, fact215, fact217, fact220, fact221, fact222, fact223, fact224, fact225, fact206, fact226, fact227, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact212) (dec_true fact202) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact206) (dec_true fact226) (dec_true fact227) (dec_true fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact231, fact232⟩, realises126⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact233, fact234, fact235, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact237, fact246, fact247, fact248, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact237) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact266, fact267⟩, realises132⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact268, fact269, fact272, fact273, fact274, fact275, fact276, fact277, fact282, fact285, fact284, fact286, fact288, fact289, fact290, fact291, fact295, fact296, fact300, fact298, fact301, fact302, fact283, fact303, fact304, fact305, fact287, fact306, fact307, fact308, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact268) (dec_false fact269) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact282) (dec_false fact285) (dec_false fact284) (dec_false fact286) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact295) (dec_true fact296) (dec_false fact300) (dec_false fact298) (dec_false fact301) (dec_false fact302) (dec_false fact283) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact287) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_true fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact314, fact310⟩, realises134⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact315, fact316, fact317, fact322, fact323, fact321, fact324, fact325, fact327, fact328, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact339, fact342, fact343, fact344, fact348, fact349, fact350, fact351, fact352, fact354, fact355, fact356, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact322) (dec_false fact323) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact339) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact318, fact346⟩, realises157⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact364, fact369, fact370, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact396, fact398, fact401, fact404, fact408, fact412, fact419, fact420, fact425, fact426, fact433, fact434, fact435, fact436, fact440, fact451, fact454, fact457, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact364) (dec_true fact369) (dec_false fact370) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact396) (dec_false fact398) (dec_false fact401) (dec_false fact404) (dec_false fact408) (dec_true fact412) (dec_false fact419) (dec_false fact420) (dec_false fact425) (dec_false fact426) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact440) (dec_false fact451) (dec_false fact454) (dec_false fact457) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact431, fact464⟩, realises160⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact466, fact468, fact469, fact472, fact473, fact474, fact476, fact477, fact480, fact481, fact475, fact482, fact483, fact470, fact465, fact484, fact489, fact490, fact493, fact495, fact496, fact497, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact510, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact466) (dec_true fact468) (dec_false fact469) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact480) (dec_false fact481) (dec_false fact475) (dec_false fact482) (dec_true fact483) (dec_false fact470) (dec_true fact465) (dec_true fact484) (dec_true fact489) (dec_true fact490) (dec_false fact493) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_true fact506) (dec_true fact510) (dec_true fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact485, fact499⟩, realises164⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact363, fact368, fact516, fact518, fact519, fact439, fact522, fact525, fact528, fact531, fact373, fact534, fact536, fact397, fact400, fact403, fact537, fact411, fact418, fact395, fact538, fact539, fact540, fact541, fact544, fact545, fact546, fact450, fact453, fact456, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact363) (dec_true fact368) (dec_true fact516) (dec_false fact518) (dec_false fact519) (dec_false fact439) (dec_false fact522) (dec_false fact525) (dec_false fact528) (dec_false fact531) (dec_false fact373) (dec_false fact534) (dec_false fact536) (dec_false fact397) (dec_false fact400) (dec_false fact403) (dec_false fact537) (dec_true fact411) (dec_false fact418) (dec_false fact395) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact450) (dec_false fact453) (dec_false fact456) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact386, fact463⟩, realises167⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact362, fact367, fact47, fact547, fact548, fact8, fact10, fact12, fact14, fact197, fact199, fact20, fact5, fact189, fact549, fact24, fact211, fact34, fact213, fact43, fact216, fact219, fact50, fact218, fact550, fact59, fact61, fact63, fact65, fact70, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact362) (dec_true fact367) (dec_true fact47) (dec_false fact547) (dec_false fact548) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact197) (dec_false fact199) (dec_false fact20) (dec_false fact5) (dec_false fact189) (dec_false fact549) (dec_true fact24) (dec_true fact211) (dec_true fact34) (dec_false fact213) (dec_false fact43) (dec_true fact216) (dec_true fact219) (dec_true fact50) (dec_true fact218) (dec_false fact550) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_true fact65) (dec_true fact70) (dec_true fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact81, fact83⟩, realises169⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared01.fact160, Shared01.fact178, Shared01.fact175, fact551, fact552, Shared01.fact187, Shared01.fact186, Shared01.fact188, Shared01.fact190, Shared01.fact181, Shared01.fact166, Shared01.fact179, Shared01.fact168, Shared01.fact161, Shared01.fact159, Shared01.fact150, fact157, Shared01.fact176, Shared01.fact177, Shared01.fact172, fact553, fact554, Shared01.fact162, fact555, Shared01.fact180, Shared01.fact157, Shared01.fact163, Shared01.fact165, Shared01.fact167, Shared01.fact164, Shared01.fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared01.fact160) (dec_true Shared01.fact178) (dec_true Shared01.fact175) (dec_false fact551) (dec_false fact552) (dec_false Shared01.fact187) (dec_false Shared01.fact186) (dec_false Shared01.fact188) (dec_false Shared01.fact190) (dec_false Shared01.fact181) (dec_false Shared01.fact166) (dec_false Shared01.fact179) (dec_true Shared01.fact168) (dec_true Shared01.fact161) (dec_true Shared01.fact159) (dec_true Shared01.fact150) (dec_true fact157) (dec_true Shared01.fact176) (dec_false Shared01.fact177) (dec_false Shared01.fact172) (dec_false fact553) (dec_false fact554) (dec_false Shared01.fact162) (dec_false fact555) (dec_false Shared01.fact180) (dec_true Shared01.fact157) (dec_true Shared01.fact163) (dec_true Shared01.fact165) (dec_true Shared01.fact167) (dec_true Shared01.fact164) (dec_true Shared01.fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared01.fact156, Shared01.fact184⟩, realises187⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
