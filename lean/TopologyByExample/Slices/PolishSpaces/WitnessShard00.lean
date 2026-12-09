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
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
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
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h9 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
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
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact3 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic51 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact10 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact12 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact14 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact16 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact19 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact20 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic10 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic51 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact23 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(DiscreteTopology (sp1)) :=
  propLogic51 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact26 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic51 _ _ _ fact25 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact27 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact28 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact29 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h59 : Nonempty (ℕ → Bool) := inferInstance
  have h61 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h61
  have _h60 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h61
    exact (inferInstance))
  propLogic52 _ _ _ Shared01.fact5 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact30 : ¬(CompactSpace (sp1)) :=
  propLogic52 _ _ _ fact29 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact31 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact32 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact33 : RegularSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact34 : RegularSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact33 Shared01.fact37 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact35 : RegularSpace (sp1) :=
  propLogic54 _ _ _ fact32 fact34 («conditional_rule.sum-regular» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact36 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact37 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact39 : WeaklyLocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact38 Shared01.fact45 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact40 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic54 _ _ _ fact37 fact39 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact41 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact35 fact40 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact42 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact43 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact44 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact43 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact45 : SigmaCompactSpace (sp1) :=
  propLogic54 _ _ _ fact42 fact44 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact46 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact47 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact48 : BaireSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact47 fact32 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact49 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact50 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  propLogic16 _ _ _ _ _ fact46 fact48 fact42 fact49 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact51 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact50 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact52 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact53 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact54 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact53 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic15 _ _ _ _ fact14 fact52 fact54 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact57 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic51 _ _ _ fact58 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic57 _ _ _ fact55 fact59 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact61 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact62 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact61 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h121 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h123 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h123
  have h125 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h125
  have h124 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h125
    exact (inferInstance))
  let : Nonempty ℕ := h124
  have _h122 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic58 _ _ _ _ _ _ _ _ _ _ _ fact14 fact62 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact65 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact66 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact67 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact66 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact31 fact37 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact69 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact32 fact37 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic24 _ _ _ _ _ _ fact68 fact65 fact14 fact69 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h142 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h144 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h144
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  have h145 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h146
    exact (inferInstance))
  let : Nonempty ℕ := h145
  have _h143 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic59 _ _ _ _ _ _ _ _ _ _ _ fact65 fact67 fact14 fact62 fact70 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact74 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic60 _ _ _ fact73 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact75 : SecondCountableTopology (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact76 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact75 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact77 : SecondCountableTopology (sp1) :=
  propLogic54 _ _ _ fact19 fact76 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact78 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic51 _ _ _ fact78 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h161 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h152 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact77 fact79 h161
  exact h152
private theorem fact81 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact82 : CompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact40 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact83 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic61 _ _ _ _ _ fact82 Shared01.fact28 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact84 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact78 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact85 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact84 Shared01.fact32 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact86 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact87 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic54 _ _ _ fact81 fact86 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact88 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact89 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact90 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic54 _ _ _ fact88 fact89 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact91 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact88 fact19 fact32 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact92 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact93 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact94 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact93 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact95 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic54 _ _ _ fact91 fact94 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact96 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact97 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact98 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic13 _ _ _ _ fact19 fact97 fact91 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact99 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h198 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h197 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact99 h198
    exact h197
private theorem fact101 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h200 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h200
  have _h199 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h200
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact0 fact100 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact102 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic13 _ _ _ _ fact76 fact101 fact94 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact103 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic54 _ _ _ fact98 fact102 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact37 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic31 _ _ _ fact104 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic54 _ _ _ fact68 fact105 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic54 _ _ _ fact65 fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact108 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h213 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h214 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact109 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h217 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h218 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic63 _ _ _ Shared01.fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact111 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact110 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact113 : T1Space (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact42 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact114 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact16 fact113 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact116 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic26 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact117 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact121 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact120 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact122 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact123 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact122 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact124 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact125 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact35 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact126 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
private theorem fact127 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact17 fact126 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact129 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact108 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact130 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact131 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact130 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact132 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact133 : ¬(WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact132 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact134 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact135 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact136 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact135 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact38 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact138 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic69 _ _ _ _ Shared01.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact139 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic70 _ _ fact138 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact140 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic71 _ _ _ Shared00.fact32 fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact141 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h283 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h284 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic72 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 fact125 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact143 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact144 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact14 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact145 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact32 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact146 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h296 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic73 _ _ _ _ _ fact143 fact144 fact145 fact138 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact147 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared00.fact12 fact146 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact149 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact150 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact149 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic74 _ _ _ fact150 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact152 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact153 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact22 fact152 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact154 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h312 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h305 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact153 fact154 h312
  exact h305
private theorem fact156 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact157 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact156 fact145 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact158 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact18 fact157 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact159 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact160 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact19 fact159 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact161 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact162 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact23 fact161 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact163 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact25 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact164 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact165 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact166 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ _ fact152 fact165 fact161 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact167 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact46 fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact6 fact143 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact169 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ Shared00.fact42 fact144 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact170 : ¬(PreconnectedSpace (sp3)) :=
  have h343 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h343
  have _h342 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h345 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h345
  have _h344 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h345
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact171 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h349 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h349
  have _h348 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h351 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h351
  have _h350 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h351
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact172 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact111 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact174 : T1Space (sp3) :=
  propLogic65 _ _ _ fact114 Shared02.fact73 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact115 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic26 _ _ _ fact174 fact175 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact177 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic66 _ _ _ fact117 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact178 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic66 _ _ _ fact118 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ fact119 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic66 _ _ _ fact121 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact181 : ¬(DiscreteTopology (sp3)) :=
  propLogic66 _ _ _ fact123 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact182 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic66 _ _ _ fact124 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact183 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic65 _ _ _ fact127 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact184 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact170 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact186 : ¬(CompactSpace (sp3)) :=
  propLogic66 _ _ _ fact131 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact187 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic66 _ _ _ fact133 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact188 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact189 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic66 _ _ _ fact136 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic64 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact191 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic75 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h395 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h395
  have _h394 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h397 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h397
  have _h396 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h397
    exact (inferInstance))
  propLogic76 _ _ _ fact111 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact194 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact147 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact197 : SecondCountableTopology (sp3) :=
  propLogic65 _ _ _ fact153 Shared02.fact68 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic66 _ _ _ fact154 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h412 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h407 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact197 fact198 h412
  exact h407
private theorem fact200 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic65 _ _ _ fact158 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact201 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact160 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact202 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact162 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact203 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact167 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic65 _ _ _ fact168 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact205 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic65 _ _ _ fact169 Shared02.fact69 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact206 : T1Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact207 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  have _h429 : Nonempty (ℕ → Bool) := inferInstance
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → Bool)))
private theorem fact208 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  have _h432 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → ℕ)))
private theorem fact209 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact11 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact210 : ¬(PreconnectedSpace (sp2)) :=
  propLogic77 _ _ _ _ _ fact207 fact208 fact209 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact211 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact12 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic78 _ _ _ _ _ fact207 fact208 fact211 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact213 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic78 _ _ _ _ _ fact207 fact208 fact110 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact215 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact214 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact216 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact74 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact217 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact43 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
private theorem fact218 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact216 fact217 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact219 : TotallyDisconnectedSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact61 fact125 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact220 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact75 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact221 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact34 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact222 : TotallySeparatedSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact220 fact221 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact223 : ZeroDimensionalSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact84 fact145 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic78 _ _ _ _ _ fact207 fact208 fact120 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact225 : ¬(DiscreteTopology (sp2)) :=
  propLogic77 _ _ _ _ _ fact207 fact208 fact122 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact226 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact65 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact227 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared01.fact36 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
private theorem fact228 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact226 fact227 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact229 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact230 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact229 fact126 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact231 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
private theorem fact232 : ¬(ContractibleSpace (sp2)) :=
  propLogic80 _ _ _ _ _ fact207 fact208 fact231 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic81 _ _ _ _ Shared01.fact21 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic77 _ _ _ _ _ fact207 fact208 fact233 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact235 : ¬(CompactSpace (sp2)) :=
  propLogic77 _ _ _ _ _ fact207 fact208 fact130 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact236 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic78 _ _ _ _ _ fact207 fact208 fact132 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact237 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic7 _ _ fact236 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact238 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic78 _ _ _ _ _ fact207 fact208 fact135 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact239 : T2Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact240 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact33 fact38 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact241 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic82 _ _ _ _ _ _ fact207 fact208 fact239 fact240 fact58 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic83 _ _ _ _ _ fact207 fact208 fact58 fact139 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ _ _ _ _ fact207 fact208 fact239 fact240 fact58 fact138 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact245 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact75 fact152 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact246 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ _ _ _ _ _ fact207 fact208 fact239 fact245 fact240 fact58 fact138 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic86 _ _ _ _ _ fact207 fact208 fact104 fact143 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic87 _ _ _ _ _ fact223 fact248 fact245 fact225 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp2)))
private theorem fact250 : T1Space (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact206 fact113 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h518 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h515 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic88 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) fact223 fact245 fact250 h518
    exact h515
private theorem fact252 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic88 _ _ _ _ fact223 fact245 fact250 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact253 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact254 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic86 _ _ _ _ _ fact207 fact208 fact253 fact157 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact255 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact256 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic86 _ _ _ _ _ fact207 fact208 fact255 fact159 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact257 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic86 _ _ _ _ _ fact207 fact208 fact93 fact161 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact258 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact75 fact100 fact93 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact258 fact166 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact260 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ _ _ fact207 fact208 fact66 fact144 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact261 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h538 : Nonempty (ℕ → Bool) := inferInstance
  have _h539 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h542 : Nonempty (ℕ → Bool) := inferInstance
  have _h543 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact263 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact110 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact264 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact261 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact265 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact264 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact266 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact216 fact217 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact267 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact61 fact125 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact268 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact220 fact221 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact269 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact84 fact145 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact270 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact120 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact271 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact122 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact272 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact226 fact227 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact273 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact229 fact126 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact274 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact262 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact275 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact261 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact276 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact130 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact277 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact132 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact278 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact279 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic64 _ _ _ fact135 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact280 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact282 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic89 _ _ _ _ _ fact239 fact280 fact43 fact281 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact283 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic66 _ _ _ fact282 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact284 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic71 _ _ _ fact58 fact139 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact285 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h588 : Nonempty (ℕ → Bool) := inferInstance
  have _h589 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic90 _ _ _ fact240 fact138 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact286 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact287 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h595 : Nonempty (ℕ → Bool) := inferInstance
  propLogic91 _ _ _ _ _ _ fact82 fact84 fact75 fact206 fact58 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact288 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ fact287 fact146 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact290 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic74 _ _ _ fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact291 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact75 fact152 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact292 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact206 fact113 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h607 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h602 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic88 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact269 fact291 fact292 h607
    exact h602
private theorem fact294 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic88 _ _ _ _ fact145 fact152 fact113 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem fact295 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact92 fact294 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact296 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact253 fact157 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact297 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact255 fact159 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact298 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact93 fact161 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact258 fact166 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact104 fact143 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact301 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact66 fact144 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact302 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h625 : Nonempty (ℕ → ℕ) := inferInstance
  have h627 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h627
  have _h626 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h627
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h630 : Nonempty (ℕ → ℕ) := inferInstance
  have h632 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h632
  have _h631 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h632
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact304 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact110 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact305 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact306 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic8 _ _ fact305 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact307 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact217 Shared02.fact74 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact308 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact125 Shared02.fact64 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact309 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact221 Shared02.fact75 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact310 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact145 Shared02.fact78 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact120 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact312 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact122 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact313 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact227 Shared02.fact65 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact314 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact126 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact315 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact303 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact316 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic8 _ _ fact302 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact317 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact130 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact318 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact132 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact319 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact318 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact320 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact135 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic52 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact322 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic92 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h673 : Nonempty (ℕ → ℕ) := inferInstance
  have h675 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h675
  have _h674 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h675
    exact (inferInstance))
  propLogic93 _ _ _ fact110 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact323 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact325 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic31 _ _ _ fact146 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact327 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic60 _ _ _ fact150 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact328 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact152 Shared02.fact68 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact329 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact113 Shared02.fact73 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h690 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h685 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic88 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact310 fact328 fact329 h690
    exact h685
private theorem fact331 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact294 Shared02.fact50 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact332 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact157 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact159 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact161 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact166 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact143 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact337 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact144 Shared02.fact69 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact209 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact339 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared01.fact27 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact340 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic8 _ _ fact149 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact341 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic94 _ _ _ _ fact339 fact113 fact340 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → ℕ)))
private theorem fact342 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact343 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact344 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h718 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h717 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic88 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact145 fact152 fact113 h718
    exact h717
private theorem fact346 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic67 _ _ Shared02.fact45 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact347 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic67 _ _ Shared02.fact46 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact348 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact350 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact351 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact350 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact352 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic94 _ _ _ _ fact56 fact206 fact351 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (ℕ → Bool)))
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact354 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic81 _ _ _ _ Shared02.fact54 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact356 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact357 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact84 fact104 fact75 fact57 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact358 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact14 Shared02.fact118 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h744 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h745 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact15 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact360 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h748 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h749 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact2 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact361 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic95 _ _ _ fact54 Shared02.fact125 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact362 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact361 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h756 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h757 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact364 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h760 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h761 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact365 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h764 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h765 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h768 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h769 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact17 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact367 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h772 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h773 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic66 _ _ _ fact21 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact368 : ¬(DiscreteTopology (sp0)) :=
  have _h776 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic96 _ _ fact23 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact369 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h779 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h780 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact25 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact370 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h783 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h784 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ _ _ fact48 fact52 fact55 Shared02.fact144 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact371 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact372 : ¬(ContractibleSpace (sp0)) :=
  propLogic66 _ _ _ fact371 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact373 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic74 _ _ _ Shared02.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact374 : ¬(CompactSpace (sp0)) :=
  have _h793 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h794 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared02.fact112 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact375 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h798 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h799 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared02.fact146 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact376 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact377 : ¬(SigmaCompactSpace (sp0)) :=
  have _h803 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h804 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic64 _ _ _ Shared02.fact111 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact378 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic71 _ _ _ fact50 Shared02.fact139 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic66 _ _ _ fact55 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact380 : T2Space (sp0) :=
  propLogic1 _ _ _ fact46 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact381 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic99 _ _ _ _ fact380 fact376 fact378 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact382 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact383 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact19 Shared02.fact122 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact68 Shared02.fact109 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact385 : BaireSpace (sp0) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact386 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic41 _ _ _ _ _ fact358 fact383 fact385 fact381 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact387 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact388 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h827 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h828 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact73 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h832 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h831 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact14 fact2 h832
  exact h831
private theorem fact390 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h833 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h834 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic100 _ _ _ _ _ fact36 fact389 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact391 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h837 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h838 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic95 _ _ _ fact8 Shared02.fact140 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact392 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h841 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h842 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic74 _ _ _ Shared02.fact132 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact393 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h845 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h846 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic74 _ _ _ Shared02.fact131 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact394 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h849 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h850 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic74 _ _ _ Shared02.fact129 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact395 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h853 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h854 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic74 _ _ _ Shared02.fact128 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact396 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact65 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact397 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic8 _ _ fact53 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact398 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact399 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact398 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact400 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact399 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact401 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic21 _ _ _ Shared00.fact34 Shared00.fact25 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (Circle)))
private theorem fact402 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic8 _ _ fact401 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact18, fact22, fact24, fact26, fact6, fact27, fact28, fact30, fact41, fact45, fact51, fact60, fact63, fact64, fact71, fact72, fact74, fact80, fact79, fact87, fact90, fact95, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact6) (dec_false fact27) (dec_false fact28) (dec_false fact30) (dec_true fact41) (dec_true fact45) (dec_false fact51) (dec_false fact60) (dec_false fact63) (dec_false fact64) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact80) (dec_false fact79) (dec_true fact87) (dec_true fact90) (dec_true fact95) (dec_true fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact106, fact107⟩, realises26⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact108, fact109, fact111, fact112, fact116, fact115, fact117, fact118, fact119, fact121, fact123, fact124, fact127, fact128, fact129, fact131, fact134, fact136, fact137, fact140, fact141, fact142, fact147, fact148, fact151, fact155, fact154, fact158, fact160, fact162, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact116) (dec_false fact115) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact147) (dec_false fact148) (dec_false fact151) (dec_false fact155) (dec_false fact154) (dec_true fact158) (dec_true fact160) (dec_true fact162) (dec_true fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact168, fact169⟩, realises50⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact170, fact171, fact172, fact173, fact176, fact175, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact199, fact198, fact200, fact201, fact202, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact176) (dec_false fact175) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact199) (dec_false fact198) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_true fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact204, fact205⟩, realises54⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact210, fact212, fact213, fact214, fact215, fact218, fact219, fact222, fact223, fact224, fact225, fact228, fact230, fact232, fact234, fact235, fact237, fact238, fact241, fact242, fact243, fact244, fact246, fact247, fact249, fact251, fact252, fact254, fact256, fact257, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact210) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact218) (dec_true fact219) (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact228) (dec_true fact230) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact249) (dec_true fact251) (dec_true fact252) (dec_true fact254) (dec_true fact256) (dec_true fact257) (dec_true fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact248, fact260⟩, realises86⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact278, fact279, fact283, fact284, fact285, fact286, fact288, fact289, fact290, fact293, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_true fact293) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact300, fact301⟩, realises87⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact336, fact337⟩, realises89⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨fact209, fact211, fact110, fact338, fact341, fact217, fact125, fact221, fact145, fact120, fact122, fact227, fact126, fact231, fact233, fact130, fact342, fact135, fact138, fact139, fact339, fact344, fact146, fact343, fact150, fact345, fact294, fact157, fact159, fact161, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false fact209) (dec_false fact211) (dec_false fact110) (dec_false fact338) (dec_false fact341) (dec_true fact217) (dec_true fact125) (dec_true fact221) (dec_true fact145) (dec_false fact120) (dec_false fact122) (dec_true fact227) (dec_true fact126) (dec_false fact231) (dec_false fact233) (dec_false fact130) (dec_false fact342) (dec_false fact135) (dec_true fact138) (dec_false fact139) (dec_true fact339) (dec_true fact344) (dec_true fact146) (dec_true fact343) (dec_false fact150) (dec_true fact345) (dec_true fact294) (dec_true fact157) (dec_true fact159) (dec_true fact161) (dec_true fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨fact143, fact144⟩, realises90⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨fact346, fact347, fact348, fact349, fact352, fact216, fact61, fact220, fact84, fact353, fact57, fact226, fact229, fact354, fact355, fact82, fact240, fact43, fact282, fact58, fact56, fact356, fact287, fact281, fact357, fact99, fact92, fact253, fact255, fact93, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact352) (dec_true fact216) (dec_true fact61) (dec_true fact220) (dec_true fact84) (dec_false fact353) (dec_false fact57) (dec_true fact226) (dec_true fact229) (dec_false fact354) (dec_false fact355) (dec_true fact82) (dec_true fact240) (dec_true fact43) (dec_false fact282) (dec_false fact58) (dec_true fact56) (dec_true fact356) (dec_true fact287) (dec_true fact281) (dec_false fact357) (dec_true fact99) (dec_true fact92) (dec_true fact253) (dec_true fact255) (dec_true fact93) (dec_true fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨fact104, fact66⟩, realises96⟩
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact372, fact373, fact374, fact376, fact377, fact378, fact379, fact381, fact382, fact386, fact387, fact388, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact384, fact396⟩, realises151⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact14, fact15, fact2, fact53, fact397, fact8, fact10, fact12, fact17, fact21, fact23, fact25, fact5, fact371, fact49, fact36, fact69, fact42, fact50, fact55, fact398, fact399, fact70, fact400, fact73, fact389, fact78, fact81, fact88, fact91, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact14) (dec_false fact15) (dec_false fact2) (dec_false fact53) (dec_false fact397) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact5) (dec_false fact371) (dec_true fact49) (dec_true fact36) (dec_true fact69) (dec_true fact42) (dec_false fact50) (dec_false fact55) (dec_false fact398) (dec_false fact399) (dec_false fact70) (dec_false fact400) (dec_false fact73) (dec_false fact389) (dec_false fact78) (dec_true fact81) (dec_true fact88) (dec_true fact91) (dec_true fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact68, fact65⟩, realises155⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared00.fact10, Shared00.fact9, Shared00.fact37, fact401, fact402, Shared00.fact44, Shared00.fact43, Shared00.fact45, Shared00.fact47, Shared00.fact41, Shared00.fact25, Shared00.fact39, Shared00.fact17, Shared00.fact11, Shared00.fact30, Shared00.fact3, Shared00.fact35, Shared00.fact13, Shared00.fact38, Shared00.fact32, Shared00.fact31, Shared00.fact2, Shared00.fact12, Shared00.fact0, Shared00.fact40, Shared00.fact33, Shared00.fact26, Shared00.fact18, Shared00.fact19, Shared00.fact23, Shared00.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared00.fact10) (dec_true Shared00.fact9) (dec_true Shared00.fact37) (dec_false fact401) (dec_false fact402) (dec_false Shared00.fact44) (dec_false Shared00.fact43) (dec_false Shared00.fact45) (dec_false Shared00.fact47) (dec_false Shared00.fact41) (dec_false Shared00.fact25) (dec_false Shared00.fact39) (dec_true Shared00.fact17) (dec_false Shared00.fact11) (dec_false Shared00.fact30) (dec_true Shared00.fact3) (dec_true Shared00.fact35) (dec_true Shared00.fact13) (dec_false Shared00.fact38) (dec_false Shared00.fact32) (dec_true Shared00.fact31) (dec_true Shared00.fact2) (dec_true Shared00.fact12) (dec_true Shared00.fact0) (dec_false Shared00.fact40) (dec_false Shared00.fact33) (dec_false Shared00.fact26) (dec_true Shared00.fact18) (dec_true Shared00.fact19) (dec_true Shared00.fact23) (dec_true Shared00.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared00.fact6, Shared00.fact42⟩, realises183⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
