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
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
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
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact3 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic36 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic36 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic36 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact10 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact8 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic36 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact12 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic36 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact14 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
private theorem fact16 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact17 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic17 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic36 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact19 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact20 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact5 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact22 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic36 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact23 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact2 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact24 : ¬(DiscreteTopology (sp1)) :=
  propLogic36 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact26 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic36 _ _ _ fact25 («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact27 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact28 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact29 : ¬(CompactSpace (sp1)) :=
  propLogic41 _ _ _ Shared00.fact252 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact30 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact31 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact32 : RegularSpace (sp1) :=
  propLogic55 _ _ _ fact31 Shared00.fact282 («conditional_rule.sum-regular» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact33 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact34 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact35 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic55 _ _ _ fact34 Shared00.fact304 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact36 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact32 fact35 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact37 : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact38 : SigmaCompactSpace (sp1) :=
  propLogic55 _ _ _ fact37 Shared00.fact291 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact39 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact40 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact41 : BaireSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact40 fact31 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact42 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  propLogic16 _ _ _ _ _ fact39 fact41 fact37 fact42 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact44 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic36 _ _ _ fact43 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact45 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact46 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem fact47 : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact48 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogic15 _ _ _ _ fact14 fact45 fact47 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact49 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic49 _ _ _ fact48 Shared00.fact271 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h92 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h94 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h94
  have h96 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h96
  have h95 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h96
    exact (inferInstance))
  let : Nonempty ℕ := h95
  have _h93 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ fact14 Shared00.fact295 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact52 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact30 fact34 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact54 : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ _ fact31 fact34 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic80 _ _ _ _ _ _ fact53 fact52 fact14 fact54 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h109 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  have h111 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h111
  have h113 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h113
  have h112 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h113
    exact (inferInstance))
  let : Nonempty ℕ := h112
  have _h110 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ fact52 Shared00.fact289 fact14 Shared00.fact295 fact55 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact59 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic51 _ _ _ fact58 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact60 : SecondCountableTopology (sp1) :=
  propLogic55 _ _ _ fact19 Shared00.fact288 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact61 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic36 _ _ _ fact61 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h124 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h119 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact60 fact62 h124
  exact h119
private theorem fact64 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem fact65 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic55 _ _ _ fact64 Shared00.fact268 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact67 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic55 _ _ _ fact66 Shared00.fact270 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact68 : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic5 _ _ _ _ fact66 fact19 fact31 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact69 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic55 _ _ _ fact68 Shared00.fact262 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact70 : PerfectlyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact71 : CompletelyNormalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact72 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic12 _ _ _ _ fact19 fact71 fact68 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact73 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic55 _ _ _ fact72 Shared00.fact302 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic55 _ _ _ fact53 Shared00.fact254 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact75 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic55 _ _ _ fact52 Shared00.fact289 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact76 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h148 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h149 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact77 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h152 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h153 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact78 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact79 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact76 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact80 : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact338 Shared02.fact31 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact82 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic39 _ _ _ fact80 fact81 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact83 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact84 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact85 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact86 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact87 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact88 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact89 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact339 Shared02.fact42 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact90 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact91 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact76 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact92 : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact93 : ¬(WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact94 : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact93 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact95 : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact96 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic98 _ _ _ Shared02.fact357 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h196 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h197 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact41 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact100 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared02.fact333 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact102 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic112 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact103 : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact344 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared02.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h212 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h207 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact103 fact104 h212
  exact h207
private theorem fact106 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact340 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact107 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact341 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact108 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact345 Shared02.fact23 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact109 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact368 Shared02.fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact331 Shared02.fact5 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact111 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact362 Shared02.fact18 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(PreconnectedSpace (sp3)) :=
  have h227 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h227
  have _h226 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h229 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h229
  have _h228 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h229
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h233 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h233
  have _h232 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h235 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h235
  have _h234 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h235
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact114 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact78 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact112 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact116 : T1Space (sp3) :=
  propLogic96 _ _ _ fact80 Shared02.fact77 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact81 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic39 _ _ _ fact116 fact117 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact119 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact83 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact120 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic97 _ _ _ fact84 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic97 _ _ _ fact85 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic97 _ _ _ fact86 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact123 : ¬(DiscreteTopology (sp3)) :=
  propLogic97 _ _ _ fact87 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact124 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic97 _ _ _ fact88 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact125 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic96 _ _ _ fact89 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact126 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact113 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact127 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact128 : ¬(CompactSpace (sp3)) :=
  propLogic97 _ _ _ fact92 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact129 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic97 _ _ _ fact93 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact130 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact129 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact131 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic97 _ _ _ fact95 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact133 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact134 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h279 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h279
  have _h278 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  have h281 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h281
  have _h280 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h281
    exact (inferInstance))
  propLogic113 _ _ _ fact78 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact134 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact136 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact100 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact135 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact139 : SecondCountableTopology (sp3) :=
  propLogic96 _ _ _ fact103 Shared02.fact73 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact140 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic97 _ _ _ fact104 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h296 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h291 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact139 fact140 h296
  exact h291
private theorem fact142 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic96 _ _ _ fact106 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact143 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact107 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact144 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact108 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact145 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact109 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact146 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ fact110 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact147 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ fact111 Shared02.fact110 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact148 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  have _h311 : Nonempty (ℕ → Bool) := inferInstance
  propLogic2 _ _ Shared02.fact78 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → Bool)))
private theorem fact149 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  have _h314 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic2 _ _ Shared02.fact31 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ → ℕ)))
private theorem fact150 : ¬(PreconnectedSpace (sp2)) :=
  propLogic114 _ _ _ _ _ fact148 fact149 Shared02.fact12 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact151 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact148 fact149 Shared02.fact14 («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact148 fact149 Shared02.fact44 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact150 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact154 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact155 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact115 Shared02.fact51 («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact156 : TotallyDisconnectedSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact113 Shared02.fact41 («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact157 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic25 _ _ Shared03.fact398 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact158 : TotallySeparatedSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact119 fact157 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact159 : ZeroDimensionalSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact72 Shared02.fact20 («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact148 fact149 Shared02.fact48 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact161 : ¬(DiscreteTopology (sp2)) :=
  propLogic114 _ _ _ _ _ fact148 fact149 Shared02.fact28 («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact162 : TopologyByExample.PunctiformSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact107 Shared02.fact46 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact163 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact92 Shared02.fact42 («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact164 : ¬(ContractibleSpace (sp2)) :=
  propLogic117 _ _ _ _ _ fact148 fact149 Shared02.fact15 («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact165 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic114 _ _ _ _ _ fact148 fact149 Shared02.fact36 («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact166 : ¬(CompactSpace (sp2)) :=
  propLogic114 _ _ _ _ _ fact148 fact149 Shared02.fact3 («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact167 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact148 fact149 Shared02.fact53 («conditional_rule.wedge-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact168 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact167 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact169 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic115 _ _ _ _ _ fact148 fact149 Shared02.fact49 («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic118 _ _ _ _ _ _ fact148 fact149 Shared02.fact99 Shared02.fact96 Shared02.fact84 («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic119 _ _ _ _ _ fact148 fact149 Shared02.fact84 Shared02.fact43 («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic120 _ _ _ _ _ _ _ fact148 fact149 Shared02.fact99 Shared02.fact96 Shared02.fact84 Shared02.fact21 («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact174 : SecondCountableTopology (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact74 Shared02.fact25 («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic121 _ _ _ _ _ _ _ _ fact148 fact149 Shared02.fact99 fact174 Shared02.fact96 Shared02.fact84 Shared02.fact21 («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact148 fact149 Shared02.fact57 Shared02.fact5 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact178 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic50 _ _ _ _ _ fact159 fact177 fact174 fact161 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp2)))
private theorem fact179 : T1Space (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact78 Shared02.fact31 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h376 : (ZeroDimensionalSpace (sp2)) → (SecondCountableTopology (sp2)) → (T1Space (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := sp2
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp2) := h1
      let : SecondCountableTopology (sp2) := h2
      let : T1Space (sp2) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)
    have h373 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic90 (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) (T1Space (sp2)) (ZeroDimensionalSpace (sp2)) fact159 fact174 fact179 h376
    exact h373
private theorem fact181 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic90 _ _ _ _ fact159 fact174 fact179 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp2)))
private theorem fact182 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact148 fact149 Shared02.fact88 Shared02.fact27 («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact183 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact148 fact149 Shared02.fact89 Shared02.fact33 («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact184 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic122 _ _ _ _ _ fact148 fact149 Shared02.fact87 Shared02.fact23 («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact185 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact120 Shared02.fact52 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact186 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic116 _ _ _ _ _ fact148 fact149 Shared02.fact111 Shared02.fact18 («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h390 : Nonempty (ℕ → Bool) := inferInstance
  have _h391 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h394 : Nonempty (ℕ → Bool) := inferInstance
  have _h395 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact189 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact187 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact191 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact192 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact115 Shared02.fact51 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact193 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact113 Shared02.fact41 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact194 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact119 fact157 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact195 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact72 Shared02.fact20 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact197 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact198 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact107 Shared02.fact46 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact199 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact92 Shared02.fact42 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact200 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact202 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact203 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact204 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact203 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact205 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic99 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic97 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact207 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic98 _ _ _ Shared02.fact84 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  have _h436 : Nonempty (ℕ → Bool) := inferInstance
  have _h437 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic123 _ _ _ Shared02.fact96 Shared02.fact21 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact210 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic1 _ _ _ Shared02.fact85 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℕ))))
private theorem fact212 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) :=
  propLogic112 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact213 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact74 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact214 : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact78 Shared02.fact31 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h452 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder)
    have h447 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder := propLogic90 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ → ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) fact195 fact213 fact214 h452
    exact h447
private theorem fact216 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact86 Shared02.fact32 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact217 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact88 Shared02.fact27 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact218 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact89 Shared02.fact33 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact219 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact87 Shared02.fact23 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact220 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact120 Shared02.fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact221 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact57 Shared02.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact222 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)) :=
  propLogic96 _ _ _ Shared02.fact111 Shared02.fact18 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact223 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h468 : Nonempty (ℕ → ℕ) := inferInstance
  have h470 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h470
  have _h469 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h470
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h473 : Nonempty (ℕ → ℕ) := inferInstance
  have h475 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h475
  have _h474 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h475
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact225 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact226 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic14 _ _ fact223 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact227 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact228 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact51 Shared02.fact114 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact229 : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact41 Shared02.fact105 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact230 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ fact157 Shared02.fact118 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact231 : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact20 Shared02.fact71 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact233 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact234 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact46 Shared02.fact106 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact235 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact42 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact236 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact237 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact238 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact239 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact240 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic14 _ _ fact239 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact241 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic41 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h516 : Nonempty (ℕ → ℕ) := inferInstance
  have h518 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h518
  have _h517 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h518
    exact (inferInstance))
  propLogic124 _ _ _ Shared02.fact44 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic14 _ _ fact244 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact246 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic26 _ _ _ Shared02.fact22 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic14 _ _ fact245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem fact248 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic51 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact249 : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact25 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact250 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact31 Shared02.fact77 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h533 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h528 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic90 (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) fact231 fact249 fact250 h533
    exact h528
private theorem fact252 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact32 Shared02.fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact253 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact27 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact254 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact33 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact255 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact23 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact256 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact52 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact5 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact258 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact18 Shared02.fact110 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ Shared02.fact12 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → ℕ)))
private theorem fact260 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℕ → ℕ)))
private theorem fact261 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic14 _ _ Shared02.fact53 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact262 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared01.fact26 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact263 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact264 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h559 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h558 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic90 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) Shared02.fact20 Shared02.fact25 Shared02.fact31 h559
    exact h558
private theorem fact266 : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ Shared02.fact67 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ → Bool)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℕ → Bool)))
private theorem fact268 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact14 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h567 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h568 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact15 («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact270 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h571 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h572 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact2 («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic125 _ _ _ fact47 Shared03.fact324 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact272 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact271 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact273 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h579 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h580 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact274 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h583 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h584 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact275 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h587 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h588 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h591 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h592 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact17 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h595 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h596 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic97 _ _ _ fact21 («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact278 : ¬(DiscreteTopology (sp0)) :=
  have _h599 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic32 _ _ fact23 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact279 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h602 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h603 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic126 _ _ _ fact25 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact280 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h606 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h607 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ fact41 fact45 fact48 Shared03.fact343 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact281 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact282 : ¬(ContractibleSpace (sp0)) :=
  propLogic97 _ _ _ fact281 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact283 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic112 _ _ _ Shared03.fact323 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact284 : ¬(CompactSpace (sp0)) :=
  have _h616 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h617 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact311 («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact285 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h621 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h622 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact345 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact286 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact285 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact287 : ¬(SigmaCompactSpace (sp0)) :=
  have _h626 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h627 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic99 _ _ _ Shared03.fact310 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact43 Shared03.fact338 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact289 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic97 _ _ _ fact48 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact290 : T2Space (sp0) :=
  propLogic1 _ _ _ fact39 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ fact290 fact286 fact288 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact293 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact19 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact53 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact295 : BaireSpace (sp0) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic100 _ _ _ _ _ fact268 fact293 fact295 fact291 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact297 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h650 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h651 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic126 _ _ _ fact58 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h655 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h654 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) fact14 fact2 h655
  exact h654
private theorem fact300 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h656 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h657 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic129 _ _ _ _ _ fact33 fact299 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact301 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h660 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h661 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic125 _ _ _ fact8 Shared03.fact339 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact302 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h664 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h665 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact331 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact303 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h668 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h669 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact330 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact304 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h672 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h673 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact328 («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact305 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h676 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h677 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic112 _ _ _ Shared03.fact327 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact306 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact52 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact310 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogic14 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact311 : ¬(TopologyByExample.BiconnectedSpace Circle) :=
  propLogic23 _ _ _ Shared00.fact32 Shared02.fact356 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (Circle)))
private theorem fact312 : ¬(TopologyByExample.HasDispersionPoint Circle) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Circle)))
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact18, fact22, fact24, fact26, fact6, fact27, fact28, fact29, fact36, fact38, fact44, fact49, fact50, fact51, fact56, fact57, fact59, fact63, fact62, fact65, fact67, fact69, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact6) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact36) (dec_true fact38) (dec_false fact44) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact63) (dec_false fact62) (dec_true fact65) (dec_true fact67) (dec_true fact69) (dec_true fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact74, fact75⟩, realises26⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact76, fact77, fact78, fact79, fact82, fact81, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact105, fact104, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact82) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact105) (dec_false fact104) (dec_true fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact110, fact111⟩, realises50⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact112, fact113, fact114, fact115, fact118, fact117, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact141, fact140, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact118) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact140) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact146, fact147⟩, realises54⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact175, fact176, fact178, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_true fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact178) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact177, fact186⟩, realises86⟩
-- 0000011110011000000000100111111: sum(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℕ))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℕ)) = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  Core.mk_realises 2118130144 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118130144 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact221, fact222⟩, realises87⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨fact257, fact258⟩, realises89⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared02.fact12, Shared02.fact14, Shared02.fact44, fact259, fact260, Shared02.fact51, Shared02.fact41, fact157, Shared02.fact20, Shared02.fact48, Shared02.fact28, Shared02.fact46, Shared02.fact42, Shared02.fact15, Shared02.fact36, Shared02.fact3, fact261, Shared02.fact49, Shared02.fact21, Shared02.fact43, fact262, fact264, Shared02.fact22, fact263, Shared02.fact47, fact265, Shared02.fact32, Shared02.fact27, Shared02.fact33, Shared02.fact23, Shared02.fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared02.fact12) (dec_false Shared02.fact14) (dec_false Shared02.fact44) (dec_false fact259) (dec_false fact260) (dec_true Shared02.fact51) (dec_true Shared02.fact41) (dec_true fact157) (dec_true Shared02.fact20) (dec_false Shared02.fact48) (dec_false Shared02.fact28) (dec_true Shared02.fact46) (dec_true Shared02.fact42) (dec_false Shared02.fact15) (dec_false Shared02.fact36) (dec_false Shared02.fact3) (dec_false fact261) (dec_false Shared02.fact49) (dec_true Shared02.fact21) (dec_false Shared02.fact43) (dec_true fact262) (dec_true fact264) (dec_true Shared02.fact22) (dec_true fact263) (dec_false Shared02.fact47) (dec_true fact265) (dec_true Shared02.fact32) (dec_true Shared02.fact27) (dec_true Shared02.fact33) (dec_true Shared02.fact23) (dec_true Shared02.fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared02.fact5, Shared02.fact18⟩, realises90⟩
-- 0000011110011001110011110111111: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool))) ∧ (¬(LocallyConnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → Bool))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ∧ (TotallyDisconnectedSpace (ℕ → Bool)) ∧ (TotallySeparatedSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (TopologyByExample.PunctiformSpace (ℕ → Bool)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → Bool)) ∧ (¬(ContractibleSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → Bool))) ∧ (CompactSpace (ℕ → Bool)) ∧ (LocallyCompactSpace (ℕ → Bool)) ∧ (SigmaCompactSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → Bool)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → Bool)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → Bool)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool)) := ⟨Shared02.fact67, Shared02.fact69, Shared02.fact97, fact266, fact267, Shared02.fact115, Shared02.fact113, Shared02.fact119, Shared02.fact72, Shared02.fact109, Shared02.fact83, Shared02.fact107, Shared02.fact92, Shared02.fact70, Shared02.fact91, Shared02.fact62, Shared02.fact96, Shared02.fact100, Shared02.fact101, Shared02.fact84, Shared02.fact82, Shared02.fact59, Shared02.fact85, Shared02.fact54, Shared02.fact108, Shared02.fact63, Shared02.fact86, Shared02.fact88, Shared02.fact89, Shared02.fact87, Shared02.fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (ℕ → Bool) = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  Core.mk_realises 2129893856 (dec_false Shared02.fact67) (dec_false Shared02.fact69) (dec_false Shared02.fact97) (dec_false fact266) (dec_false fact267) (dec_true Shared02.fact115) (dec_true Shared02.fact113) (dec_true Shared02.fact119) (dec_true Shared02.fact72) (dec_false Shared02.fact109) (dec_false Shared02.fact83) (dec_true Shared02.fact107) (dec_true Shared02.fact92) (dec_false Shared02.fact70) (dec_false Shared02.fact91) (dec_true Shared02.fact62) (dec_true Shared02.fact96) (dec_true Shared02.fact100) (dec_false Shared02.fact101) (dec_false Shared02.fact84) (dec_true Shared02.fact82) (dec_true Shared02.fact59) (dec_true Shared02.fact85) (dec_true Shared02.fact54) (dec_false Shared02.fact108) (dec_true Shared02.fact63) (dec_true Shared02.fact86) (dec_true Shared02.fact88) (dec_true Shared02.fact89) (dec_true Shared02.fact87) (dec_true Shared02.fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129893856 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared02.fact57, Shared02.fact111⟩, realises96⟩
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact282, fact283, fact284, fact286, fact287, fact288, fact289, fact291, fact292, fact296, fact297, fact298, fact300, fact301, fact302, fact303, fact304, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact294, fact306⟩, realises151⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨fact14, fact15, fact2, fact46, fact307, fact8, fact10, fact12, fact17, fact21, fact23, fact25, fact5, fact281, fact42, fact33, fact54, fact37, fact43, fact48, fact308, fact309, fact55, fact310, fact58, fact299, fact61, fact64, fact66, fact68, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true fact14) (dec_false fact15) (dec_false fact2) (dec_false fact46) (dec_false fact307) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact5) (dec_false fact281) (dec_true fact42) (dec_true fact33) (dec_true fact54) (dec_true fact37) (dec_false fact43) (dec_false fact48) (dec_false fact308) (dec_false fact309) (dec_false fact55) (dec_false fact310) (dec_false fact58) (dec_false fact299) (dec_false fact61) (dec_true fact64) (dec_true fact66) (dec_true fact68) (dec_true fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨fact53, fact52⟩, realises155⟩
-- 1110000000001001110011110001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (PreconnectedSpace Circle) ∧ (TopologyByExample.PathPreconnectedSpace Circle) ∧ (LocallyConnectedSpace Circle) ∧ (¬(TopologyByExample.BiconnectedSpace Circle)) ∧ (¬(TopologyByExample.HasDispersionPoint Circle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace Circle)) ∧ (¬(TotallyDisconnectedSpace Circle)) ∧ (¬(TotallySeparatedSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(TopologyByExample.PunctiformSpace Circle)) ∧ (TopologyByExample.HasCountableDispersionSet Circle) ∧ (¬(ContractibleSpace Circle)) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (SigmaCompactSpace Circle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Circle)) ∧ (¬(TopologyByExample.HasIsolatedPoint Circle)) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.FiniteDimensionalSpace Circle) ∧ (TopologyByExample.CountableDimensionalSpace Circle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := ⟨Shared00.fact10, Shared00.fact9, Shared00.fact35, fact311, fact312, Shared00.fact42, Shared00.fact41, Shared00.fact43, Shared00.fact45, Shared00.fact39, Shared02.fact356, Shared00.fact37, Shared02.fact339, Shared00.fact11, Shared00.fact28, Shared02.fact329, Shared00.fact33, Shared02.fact335, Shared00.fact36, Shared02.fact357, Shared02.fact354, Shared02.fact353, Shared02.fact333, Shared02.fact352, Shared00.fact38, Shared00.fact31, Shared02.fact348, Shared02.fact340, Shared02.fact341, Shared02.fact345, Shared02.fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow (Circle) = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  Core.mk_realises 2029228039 (dec_true Shared00.fact10) (dec_true Shared00.fact9) (dec_true Shared00.fact35) (dec_false fact311) (dec_false fact312) (dec_false Shared00.fact42) (dec_false Shared00.fact41) (dec_false Shared00.fact43) (dec_false Shared00.fact45) (dec_false Shared00.fact39) (dec_false Shared02.fact356) (dec_false Shared00.fact37) (dec_true Shared02.fact339) (dec_false Shared00.fact11) (dec_false Shared00.fact28) (dec_true Shared02.fact329) (dec_true Shared00.fact33) (dec_true Shared02.fact335) (dec_false Shared00.fact36) (dec_false Shared02.fact357) (dec_true Shared02.fact354) (dec_true Shared02.fact353) (dec_true Shared02.fact333) (dec_true Shared02.fact352) (dec_false Shared00.fact38) (dec_false Shared00.fact31) (dec_false Shared02.fact348) (dec_true Shared02.fact340) (dec_true Shared02.fact341) (dec_true Shared02.fact345) (dec_true Shared02.fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228039 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared02.fact331, Shared02.fact362⟩, realises183⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
