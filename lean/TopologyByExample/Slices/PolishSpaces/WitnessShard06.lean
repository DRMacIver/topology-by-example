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
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty (ℕ → unitInterval) := inferInstance
  have h4 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h4
  have h6 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h6
  have h5 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h6
    exact (inferInstance))
  let : Nonempty ℕ := h5
  have _h3 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h9 : Nonempty (ℕ → unitInterval) := inferInstance
  have h11 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h11
  have h13 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h13
  have h12 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h13
    exact (inferInstance))
  let : Nonempty ℕ := h12
  have _h10 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ Shared02.fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h19 : Nonempty (ℕ → Bool) := inferInstance
  have h21 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h21
  have _h20 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h21
    exact (inferInstance))
  propLogic49 _ _ _ fact2 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic128 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic126 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact186 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic126 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact11 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact185 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic126 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact13 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact187 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic126 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact15 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic65 _ _ Shared01.fact189 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact16 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic126 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ Shared01.fact170 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic126 _ _ _ fact17 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact19 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic54 _ _ Shared01.fact170 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact20 : ¬(DiscreteTopology (sp1)) :=
  propLogic126 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact9 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact22 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic126 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact23 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact24 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact25 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h64 : Nonempty (ℕ → Bool) := inferInstance
  have h66 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h66
  have _h65 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h66
    exact (inferInstance))
  propLogic50 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact26 : ¬(CompactSpace (sp1)) :=
  propLogic128 _ _ _ fact25 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact27 : RegularSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact151 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact28 : RegularSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact29 : RegularSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact28 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact30 : RegularSpace (sp1) :=
  propLogic125 _ _ _ fact27 fact29 («conditional_rule.sum-regular» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact31 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact148 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact32 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact33 : WeaklyLocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact32 Shared01.fact77 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact34 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic125 _ _ _ fact31 fact33 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact35 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact30 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact36 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact148 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact37 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact38 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact37 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact39 : SigmaCompactSpace (sp1) :=
  propLogic125 _ _ _ fact36 fact38 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact40 : T2Space (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact168 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact154 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact42 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact43 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact40 fact42 fact36 fact43 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact45 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic126 _ _ _ fact44 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact46 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact47 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact48 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact47 fact19 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact49 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact50 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact51 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact52 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic49 _ _ _ fact51 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact53 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic160 _ _ _ fact48 fact52 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact54 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic191 _ _ _ Shared01.fact174 Shared01.fact158 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h122 : Nonempty (ℕ → unitInterval) := inferInstance
  have h124 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h124
  have h126 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h126
  have h125 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h126
    exact (inferInstance))
  let : Nonempty ℕ := h125
  have _h123 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic192 _ _ _ fact54 fact3 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact56 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact57 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact58 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact59 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact41 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact60 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact61 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact39 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact62 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h141 : Nonempty (ℕ → Bool) := inferInstance
  propLogic89 _ _ _ _ _ _ fact58 fact59 fact60 fact61 fact51 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact63 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic110 _ _ _ _ _ fact62 Shared01.fact35 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact64 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic33 _ _ _ fact57 fact63 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact56 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact67 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic145 _ _ _ fact66 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact68 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact182 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact69 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact60 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact70 : SecondCountableTopology (sp1) :=
  propLogic125 _ _ _ fact68 fact69 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact71 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact72 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic126 _ _ _ fact71 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h158 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h149 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact70 fact72 h158
  exact h149
private theorem fact74 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact150 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact75 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact76 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact77 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact78 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic25 _ _ _ _ fact68 fact76 fact77 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact79 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ _ _ fact68 fact27 fact78 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact80 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact79 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact81 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic126 _ _ _ fact80 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact82 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic126 _ _ _ fact79 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact83 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic126 _ _ _ fact78 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact84 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic126 _ _ _ fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact4 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact86 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact85 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact87 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic125 _ _ _ fact41 fact86 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact88 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact183 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact89 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact35 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact90 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic38 _ _ _ fact89 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact91 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic125 _ _ _ fact88 fact90 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact92 : ¬(PreconnectedSpace (sp3)) :=
  have _h194 : Nonempty (ℕ → Bool) := inferInstance
  have _h195 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact93 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h198 : Nonempty (ℕ → Bool) := inferInstance
  have _h199 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact94 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic64 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact95 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact92 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact96 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic62 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact97 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact98 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic62 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact99 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact100 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic62 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact104 : ¬(DiscreteTopology (sp3)) :=
  propLogic64 _ _ _ fact50 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact105 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic62 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact106 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact93 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact107 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact108 : CompactSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact148 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact109 : CompactSpace (sp3) :=
  propLogic63 _ _ _ fact58 fact108 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact110 : RegularSpace (sp3) :=
  propLogic63 _ _ _ fact28 fact27 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact111 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic63 _ _ _ fact32 fact31 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact112 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact113 : SigmaCompactSpace (sp3) :=
  propLogic63 _ _ _ fact37 fact36 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact114 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact115 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact116 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact117 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact114 fact115 fact37 fact116 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact118 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ fact117 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact119 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic69 _ _ _ fact51 fact48 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h252 : Nonempty (ℕ → Bool) := inferInstance
  have _h253 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic75 _ _ _ fact2 fact54 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact122 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact62 fact57 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ _ _ fact59 fact85 fact60 fact50 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic94 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact126 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact127 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic77 _ _ _ _ _ fact58 fact108 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic62 _ _ _ fact71 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact129 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic62 _ _ _ fact80 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact130 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ fact79 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ fact78 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact133 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic63 _ _ _ fact85 fact41 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic63 _ _ _ fact89 fact88 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact135 : T1Space (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact74 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact136 : T1Space (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact169 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact137 : T1Space (sp2) :=
  propLogic63 _ _ _ fact135 fact136 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact138 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact55 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact139 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic173 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact140 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic174 _ _ _ fact138 fact139 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact141 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic134 _ _ _ fact140 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact142 : ¬(DiscreteTopology (sp2)) :=
  propLogic62 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact143 : ¬(Subsingleton (sp2)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact144 : ¬(PreconnectedSpace (sp2)) :=
  propLogic193 _ _ _ _ fact137 fact141 fact143 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp2)))
private theorem fact145 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact146 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact138 fact135 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact147 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared01.fact37 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact148 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic39 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact149 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic64 _ _ _ fact148 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact151 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic27 _ _ _ fact137 fact150 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact152 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic62 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact153 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact154 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact155 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic62 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact157 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic62 _ _ _ fact17 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact158 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic62 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact159 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact145 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact160 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact161 : CompactSpace (OnePoint (ℕ)) :=
  propLogic149 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact162 : CompactSpace (sp2) :=
  propLogic63 _ _ _ fact161 fact108 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact163 : RegularSpace (OnePoint (ℕ)) :=
  propLogic168 _ _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact164 : RegularSpace (sp2) :=
  propLogic63 _ _ _ fact163 fact27 («conditional_rule.sum-regular» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact165 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact166 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic63 _ _ _ fact165 fact31 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact167 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact168 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact169 : SigmaCompactSpace (sp2) :=
  propLogic63 _ _ _ fact168 fact36 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ fact44 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact171 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ _ _ fact140 fact19 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact172 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact171 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact173 : Countable (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact39 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h363 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h362 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic143 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact39 Shared01.fact35 h363
    exact h362
private theorem fact175 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic131 _ _ Shared01.fact47 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h366 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h361 : FirstCountableTopology (OnePoint (ℕ)) := propLogic33 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact174 fact175 h366
    exact h361
private theorem fact177 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact173 fact176 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic163 _ _ _ _ _ _ _ fact177 fact68 fact138 fact147 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact172 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact180 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic73 _ _ _ fact66 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact181 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic77 _ _ _ _ _ fact161 fact108 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact182 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic62 _ _ _ fact71 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact183 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic62 _ _ _ fact80 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact184 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact79 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact185 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact78 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact186 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact187 : T2Space (OnePoint (ℕ)) :=
  propLogic150 _ _ _ Shared01.fact73 Shared01.fact77 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact188 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared01.fact73 Shared01.fact77 Shared01.fact58 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact189 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ _ fact161 fact187 fact188 fact138 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact190 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact189 fact175 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact191 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact190 fact165 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic63 _ _ _ fact191 fact41 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact193 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ Shared01.fact46 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact194 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic63 _ _ _ fact193 fact88 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact195 : ¬(PreconnectedSpace (sp4)) :=
  have _h402 : Nonempty (ℕ → ℕ) := inferInstance
  have h405 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h405
  have h404 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h404
  have _h403 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact196 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h408 : Nonempty (ℕ → ℕ) := inferInstance
  have h411 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h411
  have h410 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h410
  have _h409 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact197 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic61 _ _ _ Shared01.fact43 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact198 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic49 _ _ _ fact197 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact199 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact195 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact200 : T1Space (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact74 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact201 : T1Space (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact134 Shared03.fact134 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact202 : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact201 fact201 («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact203 : T1Space (sp4) :=
  propLogic52 _ _ _ fact200 fact202 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact204 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact204 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact206 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact205 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact207 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic27 _ _ _ fact203 fact206 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact208 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact135 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact209 : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact208 («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact210 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact209 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact211 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact137 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact212 : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact211 («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact213 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic50 _ _ _ fact212 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact214 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact215 : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact214 («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic50 _ _ _ fact215 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic54 _ _ Shared01.fact42 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic49 _ _ _ fact217 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact219 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic54 _ _ Shared01.fact42 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact220 : ¬(DiscreteTopology (sp4)) :=
  propLogic49 _ _ _ fact219 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact221 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact127 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem fact222 : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact221 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic50 _ _ _ fact222 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact224 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact67 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact225 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
private theorem fact226 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact115 Shared03.fact115 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem fact227 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact226 fact226 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact228 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic52 _ _ _ fact225 fact227 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact229 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact196 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact230 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact195 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact231 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic65 _ _ Shared01.fact37 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact232 : ¬(CompactSpace (sp4)) :=
  propLogic49 _ _ _ fact231 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact233 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared01.fact37 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact234 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic49 _ _ _ fact233 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact235 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact234 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact236 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared01.fact37 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact237 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic49 _ _ _ fact236 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact238 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact126 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact239 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact238 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic50 _ _ _ fact239 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact241 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic67 _ _ _ _ Shared01.fact37 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic68 _ _ fact241 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic198 _ _ Shared03.fact117 Shared03.fact117 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact244 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic199 _ _ fact243 fact243 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact245 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic55 _ _ _ fact242 fact244 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact246 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact124 Shared03.fact124 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact247 : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact246 fact246 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h516 : Nonempty (ℕ → ℕ) := inferInstance
  have h519 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h519
  have h518 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  let : Nonempty (ℝ ⊕ ℝ) := h518
  have _h517 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  propLogic91 _ _ _ fact197 fact247 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact250 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact251 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact46 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact252 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact64 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact253 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h531 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic71 _ _ _ _ _ fact250 fact251 fact252 fact241 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact254 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact255 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic200 _ _ fact254 fact254 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact256 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic38 _ _ _ fact253 fact255 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact249 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact258 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact71 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic72 _ _ _ _ _ fact252 fact250 fact258 fact219 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic58 _ _ _ fact259 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact261 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact101 Shared03.fact101 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact261 fact261 («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic52 _ _ _ fact250 fact262 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact264 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic86 _ _ _ _ fact252 fact258 fact200 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem fact265 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact108 Shared03.fact108 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem fact266 : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact265 fact265 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact267 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic52 _ _ _ fact264 fact266 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h559 : (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) → (TopologyByExample.EmbeddableInRealLine (sp4)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) → (¬(LocallyCompactSpace (sp4))) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp4
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) := h1
      let : TopologyByExample.EmbeddableInRealLine (sp4) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace (sp4) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)
    have h544 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic201 (TopologicalSpace.IsCompletelyMetrizableSpace (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (LocallyCompactSpace (sp4)) fact263 fact267 fact256 fact235 h559
    exact h544
private theorem fact269 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact270 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact269 fact252 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact271 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact110 Shared03.fact110 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem fact272 : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact271 fact271 («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact273 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic52 _ _ _ fact270 fact272 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact274 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact114 Shared03.fact114 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact276 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact275 fact275 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact274 fact276 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact109 Shared03.fact109 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact279 fact279 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact281 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact278 fact280 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact282 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact57 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact283 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact284 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact285 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact258 fact284 fact278 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact138 Shared03.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact287 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact286 fact286 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact288 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact285 fact287 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact289 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact131 Shared03.fact131 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact290 : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact289 fact289 («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact291 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic52 _ _ _ fact251 fact290 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact292 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h607 : Nonempty (ℕ → Bool) := inferInstance
  have h609 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h609
  have _h608 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h609
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact293 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h612 : Nonempty (ℕ → Bool) := inferInstance
  have h614 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h614
  have _h613 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h614
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact294 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic49 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact295 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic14 _ _ fact292 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact297 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact40 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact298 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact297 Shared02.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact299 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact30 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact300 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact299 Shared02.fact30 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact301 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact42 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact302 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact301 Shared02.fact42 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact303 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact59 Shared02.fact41 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact304 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic49 _ _ _ fact102 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact305 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic49 _ _ _ fact50 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact306 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact31 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact307 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact306 Shared02.fact31 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact308 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact309 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact310 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact309 Shared02.fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact311 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic14 _ _ fact293 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact312 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact313 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact58 Shared02.fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact314 : RegularSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact28 Shared02.fact32 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact315 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact32 Shared02.fact44 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact316 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact317 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact37 Shared02.fact36 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic49 _ _ _ fact117 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic90 _ _ _ Shared02.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  have _h667 : Nonempty (ℕ → Bool) := inferInstance
  have h669 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h669
  have _h668 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h669
    exact (inferInstance))
  propLogic91 _ _ _ fact2 Shared02.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic14 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact322 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact62 Shared02.fact16 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact324 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic58 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact325 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h680 : (((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace Bool) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h679 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder := propLogic170 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact58 Shared02.fact7 fact325 Shared02.fact26 h680
    exact h679
private theorem fact327 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact308 Shared02.fact17 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact328 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact329 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact328 Shared02.fact19 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact331 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact330 Shared02.fact20 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact332 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact333 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact332 Shared02.fact18 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h698 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h697 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact325 h698
    exact h697
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact60 fact334 fact332 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact335 Shared02.fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact85 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact338 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic52 _ _ _ fact89 Shared02.fact35 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact339 : ¬(PreconnectedSpace (sp5)) :=
  have h707 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h707
  have _h706 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h707
    exact (inferInstance))
  have _h708 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h712 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h712
  have _h711 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h712
    exact (inferInstance))
  have _h713 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact341 : LocallyConnectedSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact61 fact54 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact342 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact339 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact343 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic62 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact344 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic62 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact346 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact347 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic62 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact349 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic62 _ _ _ fact17 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact350 : ¬(DiscreteTopology (sp5)) :=
  propLogic62 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact351 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic62 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact352 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact340 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact353 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact354 : ¬(CompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact355 : RegularSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact69 fact27 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact356 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact77 fact31 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact357 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact355 fact356 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact358 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact72 fact36 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared01.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact360 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic134 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h757 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h757
  have _h756 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h757
    exact (inferInstance))
  have _h758 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic162 _ _ _ _ _ Shared01.fact67 fact11 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact363 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic1 _ _ _ Shared01.fact48 fact57 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic94 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact366 : SecondCountableTopology (sp5) :=
  propLogic63 _ _ _ Shared01.fact71 fact68 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact367 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic62 _ _ _ fact71 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h773 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h768 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact366 fact367 h773
  exact h768
private theorem fact369 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic62 _ _ _ fact80 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact370 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ fact79 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact371 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ fact78 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact372 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic62 _ _ _ fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact38 fact41 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact374 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ Shared01.fact46 fact88 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact375 : ¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h788 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h788
  have _h787 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h790 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h790
  have _h789 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact376 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have h794 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h794
  have _h793 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  have h796 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h796
  have _h795 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic14 _ _ fact375 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact378 : ¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic27 _ _ _ fact202 fact205 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact379 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact130 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact380 : ¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact379 («conditional_rule.sum-scattered» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact381 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact113 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact382 : ¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact381 («conditional_rule.sum-discrete» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact383 : ¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic14 _ _ fact376 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact384 : ¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact385 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic196 _ _ Shared03.fact100 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact386 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic197 _ _ fact385 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact387 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact128 Shared03.fact128 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
private theorem fact388 : RegularSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact387 fact387 («conditional_rule.sum-regular» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact389 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact139 Shared03.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact390 : WeaklyLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact389 fact389 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact391 : LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic1 _ _ _ fact388 fact390 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact392 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic194 _ _ Shared03.fact120 Shared03.fact120 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact393 : SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic195 _ _ fact392 fact392 («conditional_rule.sum-sigma-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact394 : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic202 _ _ _ _ _ fact247 fact266 fact255 fact244 (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h4 := h4))
private theorem fact395 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic203 _ _ _ _ fact266 fact394 fact209 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h3 := h3))
private theorem fact396 : TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact397 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared03.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact398 : ¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic205 _ _ fact397 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h843 : (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) → (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      intro h1 h2 h3
      let : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h1
      let : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := h2
      exact («conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-linearly-orderable» (X := X) (h3 := h3) : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)
    have h842 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogic206 (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) fact266 fact394 fact209 h843
    exact h842
private theorem fact400 : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogic14 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
private theorem fact401 : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
private theorem fact402 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact84 Shared00.fact120 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact403 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact83 Shared00.fact119 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact404 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h853 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h854 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact405 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic92 _ _ _ Shared00.fact93 Shared00.fact127 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact406 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact405 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact407 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h861 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h862 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact101 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact408 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h865 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h866 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact108 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact409 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h869 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h870 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact109 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact410 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h873 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h874 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact110 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact411 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h877 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h878 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared00.fact104 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact412 : ¬(DiscreteTopology (sp0)) :=
  have _h881 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic93 _ _ Shared00.fact88 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact413 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h884 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h885 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic94 _ _ _ Shared00.fact102 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact414 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h888 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h889 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact81 Shared00.fact92 Shared00.fact94 Shared00.fact146 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact415 : ¬(ContractibleSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact85 («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact416 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic94 _ _ _ Shared00.fact89 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact417 : ¬(CompactSpace (sp0)) :=
  have _h896 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h897 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic62 _ _ _ Shared00.fact114 («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact418 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h901 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h902 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic62 _ _ _ Shared00.fact148 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact419 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact418 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact420 : ¬(SigmaCompactSpace (sp0)) :=
  have _h906 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h907 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic62 _ _ _ Shared00.fact113 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact421 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic69 _ _ _ Shared00.fact100 Shared00.fact141 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact422 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic64 _ _ _ Shared00.fact94 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact423 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared00.fact91 Shared00.fact145 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact424 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic96 _ _ _ _ fact423 fact419 fact421 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact425 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact424 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact426 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared00.fact106 Shared00.fact124 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact427 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact80 Shared00.fact111 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact428 : BaireSpace (sp0) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact429 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic24 _ _ _ _ _ fact402 fact426 fact428 fact424 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact430 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact425 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact431 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h930 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h931 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic94 _ _ _ Shared00.fact103 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact432 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h934 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h935 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ _ _ Shared00.fact82 Shared00.fact99 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact433 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h938 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h939 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic92 _ _ _ Shared00.fact101 Shared00.fact142 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact434 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h942 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h943 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic73 _ _ _ Shared00.fact134 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact435 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h946 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h947 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic73 _ _ _ Shared00.fact133 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact436 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h950 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h951 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic73 _ _ _ Shared00.fact131 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact437 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h954 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  have _h955 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic73 _ _ _ Shared00.fact130 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact438 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared00.fact107 Shared00.fact122 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact439 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact158 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact440 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic51 _ _ Shared01.fact177 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact441 : ¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval)) :=
  propLogic27 _ _ _ fact136 fact9 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact442 : ¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → unitInterval)))
private theorem fact443 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) := TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
private theorem fact444 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact27 fact31 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
private theorem fact445 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact19 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact446 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval)) :=
  propLogic19 _ _ _ fact443 fact445 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact447 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem fact448 : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact449 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
private theorem fact450 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact451 : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact452 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem fact453 : ¬(Finite TopologyByExample.HawaiianEarring) := TopologyByExample.HawaiianEarring.not_finite
private theorem fact454 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogic6 _ _ _ fact452 fact453 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact455 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic21 _ _ _ fact449 fact454 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact456 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic11 _ _ _ fact450 fact454 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact458 : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogic17 _ _ _ fact448 fact454 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact459 : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact460 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem fact461 : T2Space TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact462 : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem fact463 : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogic13 _ _ _ _ _ fact452 fact461 fact460 fact462 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact464 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogic10 _ _ _ fact449 fact454 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact465 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogic14 _ _ fact457 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact466 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact467 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem fact468 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem fact469 : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact470 : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact471 : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact469 fact470 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact472 : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact473 : CountablyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact474 : BaireSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact473 fact469 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact475 : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h1013 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  propLogic7 _ _ fact467 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact476 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  propLogic22 _ _ _ _ _ fact461 fact474 fact472 fact475 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact477 : T1Space TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact478 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogic15 _ _ _ _ fact448 fact477 fact475 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact479 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem fact480 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic14 _ _ fact479 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact481 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact482 : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic4 _ _ _ fact473 fact481 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact483 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogic24 _ _ _ _ _ fact448 fact482 fact474 fact479 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact484 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogic14 _ _ fact480 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact485 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem fact486 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem fact487 : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogic3 _ _ _ _ _ fact472 fact469 fact477 fact466 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact488 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact489 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic5 _ _ _ _ fact488 fact482 fact469 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact490 : PerfectlyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact491 : CompletelyNormalSpace TopologyByExample.HawaiianEarring :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact492 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic12 _ _ _ _ fact482 fact491 fact489 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact493 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogic1 _ _ _ fact460 fact470 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact494 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact495 : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ Shared02.fact45 Shared02.fact60 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact496 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact495 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact497 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ Shared02.fact73 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact498 : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared02.fact55 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact499 : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h1055 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic4 _ _ _ Shared02.fact54 Shared02.fact55 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact500 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact501 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact500 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact502 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic207 _ _ _ _ _ _ Shared02.fact52 Shared02.fact74 Shared02.fact54 Shared02.fact66 fact501 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact503 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact501 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact504 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
private theorem fact505 : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ Shared02.fact55 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact506 : TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := by
  first
  | infer_instance
  |
    have h1069 : (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) := by
      clear * - 
      let X : Type _ := Set.Ico (0 : ℝ) 1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1))
    have h1068 : CompletelyNormalSpace (Set.Ico (0 : ℝ) 1) := propLogic2 (CompletelyNormalSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) fact504 h1069
    exact h1068
private theorem fact508 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic12 _ _ _ _ Shared02.fact75 fact507 Shared02.fact56 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨fact0, fact1, fact4, fact5, fact8, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact7, fact23, fact24, fact26, fact35, fact39, fact45, fact53, fact55, fact56, fact64, fact65, fact67, fact73, fact72, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact7) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_true fact35) (dec_true fact39) (dec_false fact45) (dec_false fact53) (dec_false fact55) (dec_false fact56) (dec_true fact64) (dec_false fact65) (dec_false fact67) (dec_false fact73) (dec_false fact72) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact87, fact91⟩, realises27⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact92, fact93, fact94, fact95, fact97, fact98, fact99, fact100, fact101, fact103, fact104, fact105, fact96, fact106, fact107, fact109, fact112, fact113, fact118, fact119, fact120, fact121, fact122, fact123, fact125, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact96) (dec_false fact106) (dec_false fact107) (dec_true fact109) (dec_true fact112) (dec_true fact113) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact133, fact134⟩, realises40⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact144, fact145, fact149, fact151, fact153, fact150, fact154, fact155, fact156, fact157, fact142, fact158, fact152, fact159, fact160, fact162, fact167, fact169, fact170, fact141, fact171, fact172, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact144) (dec_false fact145) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact150) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact142) (dec_false fact158) (dec_false fact152) (dec_false fact159) (dec_false fact160) (dec_true fact162) (dec_true fact167) (dec_true fact169) (dec_false fact170) (dec_true fact141) (dec_false fact171) (dec_false fact172) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact192, fact194⟩, realises42⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨fact195, fact196, fact198, fact199, fact207, fact206, fact210, fact213, fact216, fact218, fact220, fact223, fact228, fact229, fact230, fact232, fact235, fact237, fact240, fact245, fact248, fact249, fact256, fact257, fact260, fact268, fact267, fact273, fact277, fact281, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact207) (dec_false fact206) (dec_false fact210) (dec_false fact213) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_false fact223) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_false fact235) (dec_false fact237) (dec_false fact240) (dec_false fact245) (dec_false fact248) (dec_false fact249) (dec_true fact256) (dec_false fact257) (dec_false fact260) (dec_true fact268) (dec_true fact267) (dec_true fact273) (dec_true fact277) (dec_true fact281) (dec_true fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨fact263, fact291⟩, realises51⟩
-- 0000011110011001110100100111111: sum(cantor-set, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (Bool)), @OrderTopology ((ℕ → Bool) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Bool))) := ⟨fact292, fact293, fact294, fact295, fact296, fact298, fact300, fact302, fact303, fact304, fact305, fact307, fact310, fact311, fact312, fact313, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact326, fact327, fact329, fact331, fact333, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ → Bool) ⊕ (Bool)) = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  Core.mk_realises 2118883808 (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact298) (dec_true fact300) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_true fact307) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_true fact326) (dec_true fact327) (dec_true fact329) (dec_true fact331) (dec_true fact333) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118883808 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Bool)), inferInstance, ⟨fact337, fact338⟩, realises98⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨fact339, fact340, fact341, fact342, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact343, fact352, fact353, fact354, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact368, fact367, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact343) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact368) (dec_false fact367) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact373, fact374⟩, realises122⟩
-- 0010000000001000110011110111111: four-real-lines
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (SigmaCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) := ⟨fact375, fact376, fact247, fact377, fact378, fact205, fact209, fact212, fact215, fact380, fact382, fact222, fact227, fact383, fact384, fact386, fact391, fact393, fact239, fact244, fact394, fact396, fact255, fact395, fact398, fact399, fact266, fact272, fact276, fact280, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact375) (dec_false fact376) (dec_true fact247) (dec_false fact377) (dec_false fact378) (dec_false fact205) (dec_false fact209) (dec_false fact212) (dec_false fact215) (dec_false fact380) (dec_false fact382) (dec_false fact222) (dec_true fact227) (dec_false fact383) (dec_false fact384) (dec_false fact386) (dec_true fact391) (dec_true fact393) (dec_false fact239) (dec_false fact244) (dec_true fact394) (dec_true fact396) (dec_true fact255) (dec_true fact395) (dec_false fact398) (dec_true fact399) (dec_true fact266) (dec_true fact272) (dec_true fact276) (dec_true fact280) (dec_true fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), inferInstance, ⟨fact262, fact290⟩, realises136⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared02.fact12, Shared02.fact13, Shared02.fact28, fact400, fact401, Shared02.fact40, Shared02.fact30, Shared02.fact42, Shared02.fact41, Shared02.fact23, Shared02.fact3, Shared02.fact31, Shared02.fact22, Shared02.fact14, Shared02.fact21, Shared02.fact7, Shared02.fact27, Shared02.fact36, Shared02.fact29, Shared02.fact24, Shared02.fact25, Shared02.fact6, Shared02.fact16, Shared02.fact0, Shared02.fact33, Shared02.fact26, Shared02.fact17, Shared02.fact19, Shared02.fact20, Shared02.fact18, Shared02.fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared02.fact12) (dec_false Shared02.fact13) (dec_true Shared02.fact28) (dec_false fact400) (dec_false fact401) (dec_true Shared02.fact40) (dec_true Shared02.fact30) (dec_true Shared02.fact42) (dec_true Shared02.fact41) (dec_true Shared02.fact23) (dec_true Shared02.fact3) (dec_true Shared02.fact31) (dec_true Shared02.fact22) (dec_false Shared02.fact14) (dec_false Shared02.fact21) (dec_true Shared02.fact7) (dec_true Shared02.fact27) (dec_true Shared02.fact36) (dec_false Shared02.fact29) (dec_true Shared02.fact24) (dec_true Shared02.fact25) (dec_true Shared02.fact6) (dec_true Shared02.fact16) (dec_true Shared02.fact0) (dec_false Shared02.fact33) (dec_true Shared02.fact26) (dec_true Shared02.fact17) (dec_true Shared02.fact19) (dec_true Shared02.fact20) (dec_true Shared02.fact18) (dec_true Shared02.fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared02.fact4, Shared02.fact35⟩, realises150⟩
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact419, fact420, fact421, fact422, fact424, fact425, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact424) (dec_false fact425) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact427, fact438⟩, realises159⟩
-- 1110000000000111110011100000000: hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (PreconnectedSpace (ℕ → unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval)) ∧ (LocallyConnectedSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ → unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ → unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval))) ∧ (¬(DiscreteTopology (ℕ → unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval))) ∧ (ContractibleSpace (ℕ → unitInterval)) ∧ (TopologyByExample.FixedPointProperty (ℕ → unitInterval)) ∧ (CompactSpace (ℕ → unitInterval)) ∧ (LocallyCompactSpace (ℕ → unitInterval)) ∧ (SigmaCompactSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → unitInterval)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → unitInterval))) ∧ (¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval))) := ⟨fact439, fact440, fact54, fact441, fact442, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact43, fact443, fact108, fact444, fact36, fact44, fact48, fact47, fact46, fact57, fact446, fact66, fact126, fact71, fact80, fact79, fact78, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow (ℕ → unitInterval) = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  Core.mk_realises 7593991 (dec_true fact439) (dec_true fact440) (dec_true fact54) (dec_false fact441) (dec_false fact442) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_true fact43) (dec_true fact443) (dec_true fact108) (dec_true fact444) (dec_true fact36) (dec_false fact44) (dec_false fact48) (dec_true fact47) (dec_true fact46) (dec_true fact57) (dec_false fact446) (dec_false fact66) (dec_false fact126) (dec_false fact71) (dec_false fact80) (dec_false fact79) (dec_false fact78) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7593991 : Nat).testBit i.val) :=
  ⟨(ℕ → unitInterval), inferInstance, ⟨fact41, fact88⟩, realises181⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨fact448, fact447, fact451, fact455, fact456, fact457, fact458, fact459, fact463, fact464, fact454, fact465, fact466, fact467, fact468, fact452, fact471, fact472, fact476, fact478, fact479, fact480, fact483, fact484, fact485, fact462, fact486, fact487, fact488, fact489, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true fact448) (dec_true fact447) (dec_true fact451) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact463) (dec_false fact464) (dec_false fact454) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_true fact452) (dec_true fact471) (dec_true fact472) (dec_false fact476) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact462) (dec_false fact486) (dec_true fact487) (dec_true fact488) (dec_true fact489) (dec_true fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨fact493, fact494⟩, realises182⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared02.fact54, Shared02.fact53, Shared02.fact68, fact495, fact496, Shared02.fact70, Shared02.fact76, Shared02.fact77, Shared02.fact78, Shared02.fact73, fact497, Shared02.fact71, fact498, fact499, Shared02.fact57, Shared02.fact51, Shared02.fact66, Shared02.fact63, Shared02.fact69, Shared02.fact61, fact500, fact501, fact502, fact503, Shared02.fact72, fact504, Shared02.fact55, fact505, fact506, Shared02.fact56, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared02.fact54) (dec_true Shared02.fact53) (dec_true Shared02.fact68) (dec_false fact495) (dec_false fact496) (dec_false Shared02.fact70) (dec_false Shared02.fact76) (dec_false Shared02.fact77) (dec_false Shared02.fact78) (dec_false Shared02.fact73) (dec_false fact497) (dec_false Shared02.fact71) (dec_true fact498) (dec_true fact499) (dec_false Shared02.fact57) (dec_false Shared02.fact51) (dec_true Shared02.fact66) (dec_true Shared02.fact63) (dec_false Shared02.fact69) (dec_false Shared02.fact61) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false Shared02.fact72) (dec_true fact504) (dec_true Shared02.fact55) (dec_true fact505) (dec_true fact506) (dec_true Shared02.fact56) (dec_true fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared02.fact52, Shared02.fact74⟩, realises184⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
