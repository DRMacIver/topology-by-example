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
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesGlue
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp1 := (TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)
private noncomputable abbrev sp2 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev sp4 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)
private noncomputable abbrev sp5 := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev sp7 := (ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp8 := (TopologyByExample.CompactCubes) ⊕ (Bool)
private noncomputable abbrev sp9 := (TopologyByExample.CombSpace) ⊕ (Bool)
private noncomputable abbrev sp10 := (TopologyByExample.CompactCubes) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp7)) :=
  have _h2 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h6 : Nonempty (ℕ → ℕ) := inferInstance
  have _h7 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic36 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic41 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic41 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact9 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic41 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact11 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic41 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact13 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
private theorem fact14 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
private theorem fact15 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
private theorem fact16 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact17 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic10 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic41 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic36 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact20 : ¬(DiscreteTopology (sp7)) :=
  propLogic36 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
private theorem fact22 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic41 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact23 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact24 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact25 : ¬(CompactSpace (sp7)) :=
  propLogic36 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  propLogic36 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact27 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic14 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact28 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic36 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact29 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
private theorem fact30 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
private theorem fact31 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
private theorem fact32 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
private theorem fact33 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
private theorem fact35 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h60 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
private theorem fact36 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic22 _ _ _ _ _ fact29 fact31 fact33 fact35 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic41 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact38 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic49 _ _ _ Shared02.fact43 fact34 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact39 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h67 : Nonempty (ℕ → ℕ) := inferInstance
  have _h68 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic156 _ _ _ _ _ Shared02.fact41 fact9 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact40 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact39 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact41 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
private theorem fact42 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
private theorem fact43 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
private theorem fact44 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact45 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared02.fact18 fact41 Shared02.fact21 fact45 fact46 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact49 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact50 : SecondCountableTopology (sp7) :=
  propLogic55 _ _ _ Shared02.fact25 fact13 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact51 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic41 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h93 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h88 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact50 fact52 h93
  exact h88
private theorem fact54 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic41 _ _ _ fact16 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact55 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic41 _ _ _ fact15 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact56 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
private theorem fact57 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic55 _ _ _ Shared02.fact23 fact56 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact58 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact59 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact60 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic12 _ _ _ _ fact13 fact59 fact56 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact61 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic55 _ _ _ Shared02.fact52 fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic55 _ _ _ Shared02.fact5 fact30 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact63 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic55 _ _ _ Shared02.fact18 fact41 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact64 : ¬(PreconnectedSpace (sp5)) :=
  have h114 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h114
  have _h113 : Nonempty (sp7) := inferInstance
  have h116 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h116
  have _h115 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h116
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h120 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h120
  have _h119 : Nonempty (sp7) := inferInstance
  have h122 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h122
  have _h121 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h122
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact66 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact64 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact68 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic97 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact70 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact71 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact72 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic97 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Bool)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic97 _ _ _ fact19 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Bool)))
private theorem fact75 : ¬(DiscreteTopology (sp5)) :=
  propLogic97 _ _ _ fact20 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic97 _ _ _ fact22 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Bool)))
private theorem fact77 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact65 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact78 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact79 : ¬(CompactSpace (sp5)) :=
  propLogic97 _ _ _ fact25 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact80 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact26 («conditional_rule.sum-weakly-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact81 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic14 _ _ fact80 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact82 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact28 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact83 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact84 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h164 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h164
  have _h163 : Nonempty (sp7) := inferInstance
  have h166 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h166
  have _h165 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h166
    exact (inferInstance))
  propLogic113 _ _ _ fact2 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Bool)))
private theorem fact86 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact63 Shared02.fact110 fact38 Shared02.fact55 fact47 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact86 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact89 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact90 : SecondCountableTopology (sp5) :=
  propLogic96 _ _ _ fact50 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (sp7)) (Y := (Bool)))
private theorem fact91 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic97 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h181 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h176 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact90 fact91 h181
  exact h176
private theorem fact93 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic97 _ _ _ fact54 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Bool)))
private theorem fact94 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact55 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact95 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic96 _ _ _ fact57 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact96 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ fact61 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact97 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic96 _ _ _ fact62 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Bool)))
private theorem fact98 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic96 _ _ _ fact63 Shared02.fact110 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Bool)))
private theorem fact99 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
private theorem fact100 : ¬(PreconnectedSpace (sp1)) :=
  have _h195 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h196 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact99 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact101 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h201 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h202 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact101 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact103 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
private theorem fact104 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h205 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h206 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact103 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact105 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic138 _ _ _ Shared02.fact233 fact35 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact106 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact107 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h213 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h214 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact7 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact108 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h217 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h218 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact9 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact109 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h221 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h222 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact11 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact110 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h225 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h226 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact17 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact111 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
private theorem fact112 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic19 _ _ _ fact111 fact9 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact113 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h233 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h234 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ _ _ fact112 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact114 : ¬(DiscreteTopology (sp1)) :=
  have _h237 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic32 _ _ Shared02.fact221 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact115 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h240 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h241 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic33 _ _ _ fact21 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact116 : SigmaCompactSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact232 fact33 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact117 : RegularSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact228 fact43 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact118 : T1Space (sp1) :=
  propLogic26 _ _ _ Shared02.fact235 fact111 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h251 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h252 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic33 _ _ _ fact16 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact120 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic105 _ _ _ _ _ fact116 fact117 fact118 fact119 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp1)))
private theorem fact121 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact122 : ¬(ContractibleSpace (sp1)) :=
  propLogic41 _ _ _ fact121 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact123 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic33 _ _ _ fact123 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact125 : ¬(CompactSpace (sp1)) :=
  have _h264 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h265 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic36 _ _ _ Shared02.fact211 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact126 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h269 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h270 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic36 _ _ _ Shared02.fact210 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact127 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact126 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact128 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic49 _ _ _ Shared02.fact227 fact36 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact129 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic41 _ _ _ fact34 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact130 : T2Space (sp1) :=
  propLogic26 _ _ _ Shared02.fact234 fact29 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact131 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic128 _ _ _ _ fact130 fact127 fact128 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact132 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact131 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact133 : SecondCountableTopology (sp1) :=
  propLogic26 _ _ _ Shared02.fact230 fact13 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact134 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact214 fact30 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact135 : BaireSpace (sp1) :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact136 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic95 _ _ _ _ _ _ fact116 fact133 fact130 fact135 fact127 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact137 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact132 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
private theorem fact139 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h294 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h295 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic33 _ _ _ fact138 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h299 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h298 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact13 fact51 h299
  exact h298
private theorem fact141 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h300 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h301 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic37 _ _ _ _ _ fact32 fact140 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact142 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h304 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h305 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic33 _ _ _ fact51 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact143 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h308 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h309 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic33 _ _ _ fact15 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact144 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact218 fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact145 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact213 fact42 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact146 : PerfectlyNormalSpace (sp1) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp1)))
private theorem fact147 : CompletelyNormalSpace (sp1) :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp1)))
private theorem fact148 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic12 _ _ _ _ fact133 fact147 fact144 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp1)))
private theorem fact149 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic26 _ _ _ Shared02.fact231 fact41 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact150 : ¬(PreconnectedSpace (sp2)) :=
  have _h324 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h325 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact151 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h328 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h329 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact152 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic41 _ _ _ fact103 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact153 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact150 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact154 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic41 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact155 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact156 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact157 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact158 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic41 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic41 _ _ _ fact112 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact161 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact162 : ¬(DiscreteTopology (sp2)) :=
  propLogic41 _ _ _ fact161 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact163 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic41 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact164 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact151 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact165 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact166 : ¬(CompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact167 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact168 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact167 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact169 : SigmaCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact232 fact33 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact170 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic41 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact171 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic157 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h372 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h373 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic156 _ _ _ _ _ Shared02.fact236 fact9 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact174 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic158 _ _ _ _ _ _ _ Shared02.fact230 fact13 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact176 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic33 _ _ _ fact138 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact177 : SecondCountableTopology (sp2) :=
  propLogic55 _ _ _ Shared02.fact230 fact13 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic41 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h388 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h383 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact177 fact178 h388
  exact h383
private theorem fact180 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic41 _ _ _ fact16 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact181 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ fact15 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact182 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact218 fact56 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact183 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact238 fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact214 fact30 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact185 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact231 fact41 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact186 : ¬(PreconnectedSpace (sp10)) :=
  have _h402 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h404 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h404
  have _h403 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h404
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact187 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h407 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h409 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h409
  have _h408 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h409
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact188 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic97 _ _ _ fact103 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact189 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic14 _ _ fact186 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact190 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic97 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact191 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic97 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact193 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic97 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact194 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic97 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic97 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic97 _ _ _ fact112 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact197 : ¬(DiscreteTopology (sp10)) :=
  propLogic97 _ _ _ fact161 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact198 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic97 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact199 : ¬(ContractibleSpace (sp10)) :=
  propLogic14 _ _ fact187 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact201 : ¬(CompactSpace (sp10)) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact202 : RegularSpace (sp10) :=
  propLogic96 _ _ _ fact43 Shared03.fact403 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact203 : WeaklyLocallyCompactSpace (sp10) :=
  propLogic96 _ _ _ fact44 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact204 : LocallyCompactSpace (sp10) :=
  propLogic1 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp10)))
private theorem fact205 : SigmaCompactSpace (sp10) :=
  propLogic96 _ _ _ fact33 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic97 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact207 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h452 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h454 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h454
  have _h453 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h454
    exact (inferInstance))
  propLogic113 _ _ _ fact103 Shared01.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic14 _ _ fact208 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact41 Shared03.fact362 fact34 Shared03.fact347 fact46 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic14 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic126 _ _ _ fact138 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact213 : SecondCountableTopology (sp10) :=
  propLogic96 _ _ _ fact13 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic97 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h469 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h464 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact213 fact214 h469
  exact h464
private theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic97 _ _ _ fact16 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact217 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact218 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic96 _ _ _ fact56 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact219 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic96 _ _ _ fact60 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic96 _ _ _ fact30 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact221 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic96 _ _ _ fact41 Shared03.fact362 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact99 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact223 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic14 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact227 : ¬(PreconnectedSpace (sp8)) :=
  have _h491 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h493 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h493
  have _h492 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h493
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h496 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h498 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h498
  have _h497 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h498
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact229 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact103 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic14 _ _ fact227 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact231 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic36 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact234 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic36 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact235 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic36 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact17 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic36 _ _ _ fact112 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact238 : ¬(DiscreteTopology (sp8)) :=
  propLogic36 _ _ _ fact161 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic36 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact240 : ¬(ContractibleSpace (sp8)) :=
  propLogic14 _ _ fact228 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact241 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact242 : CompactSpace (sp8) :=
  propLogic55 _ _ _ fact32 Shared02.fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact243 : RegularSpace (sp8) :=
  propLogic55 _ _ _ fact43 Shared02.fact93 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact244 : WeaklyLocallyCompactSpace (sp8) :=
  propLogic55 _ _ _ fact44 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact245 : LocallyCompactSpace (sp8) :=
  propLogic1 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp8)))
private theorem fact246 : SigmaCompactSpace (sp8) :=
  propLogic55 _ _ _ fact33 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic36 _ _ _ fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact248 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h541 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h543 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h543
  have _h542 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h543
    exact (inferInstance))
  propLogic124 _ _ _ fact103 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic14 _ _ fact249 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ fact41 Shared02.fact110 fact34 Shared02.fact55 fact46 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic14 _ _ fact250 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact253 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic51 _ _ _ fact138 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact254 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ fact32 Shared02.fact61 fact140 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic36 _ _ _ fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic36 _ _ _ fact16 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact15 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact258 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic55 _ _ _ fact56 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic55 _ _ _ fact60 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic55 _ _ _ fact30 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact261 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic55 _ _ _ fact41 Shared02.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact262 : ¬(PreconnectedSpace (sp4)) :=
  have h571 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h571
  have h572 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h572
  have _h570 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h574 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h574
  have _h573 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h574
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h578 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h578
  have h579 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h579
  have _h577 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h581 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h581
  have _h580 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h581
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact264 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact224 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact262 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact266 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic97 _ _ _ Shared00.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact268 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact240 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact269 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact235 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact270 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact242 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact248 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact229 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact273 : ¬(DiscreteTopology (sp4)) :=
  propLogic97 _ _ _ Shared00.fact197 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact226 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact275 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact263 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact276 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact262 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact277 : CompactSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact150 Shared02.fact61 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact278 : RegularSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact227 Shared02.fact93 («conditional_rule.sum-regular» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact279 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact244 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact280 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact281 : SigmaCompactSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact234 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact283 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact284 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h625 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h625
  have h626 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h626
  have _h624 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h628 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h628
  have _h627 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h628
    exact (inferInstance))
  propLogic113 _ _ _ Shared00.fact224 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact285 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact284 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 Shared02.fact110 Shared00.fact213 Shared02.fact55 Shared00.fact181 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact285 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact288 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact289 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ Shared00.fact150 Shared02.fact61 Shared00.fact215 («conditional_rule.sum-linearly-orderable-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact290 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic97 _ _ _ Shared00.fact199 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact291 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact194 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact292 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact200 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact293 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact191 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact294 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact243 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact295 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact157 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact296 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic96 _ _ _ Shared00.fact232 Shared02.fact110 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact297 : ¬(PreconnectedSpace (sp9)) :=
  have _h655 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h657 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h657
  have _h656 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h657
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact298 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h660 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h662 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h662
  have _h661 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h662
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact299 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic14 _ _ fact297 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact301 : T1Space (sp9) :=
  propLogic55 _ _ _ Shared03.fact19 Shared02.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact302 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic39 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact304 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact305 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact308 : ¬(DiscreteTopology (sp9)) :=
  propLogic36 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact309 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact310 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic55 _ _ _ Shared03.fact20 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact311 : ¬(ContractibleSpace (sp9)) :=
  propLogic14 _ _ fact298 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact312 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact313 : CompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact1 Shared02.fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact314 : RegularSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact4 Shared02.fact93 («conditional_rule.sum-regular» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact315 : WeaklyLocallyCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact6 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact316 : LocallyCompactSpace (sp9) :=
  propLogic1 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp9)))
private theorem fact317 : SigmaCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact17 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h707 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h709 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h709
  have _h708 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h709
    exact (inferInstance))
  propLogic124 _ _ _ Shared03.fact24 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic14 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared02.fact110 Shared03.fact28 Shared02.fact55 Shared03.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact325 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared03.fact1 Shared02.fact61 Shared03.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic36 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact327 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact21 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact328 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact22 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact329 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact23 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact330 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact42 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact331 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact7 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact332 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact39 Shared02.fact110 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact333 : ¬(PreconnectedSpace (sp3)) :=
  have _h736 : Nonempty (ℕ → Bool) := inferInstance
  have _h737 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact334 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h740 : Nonempty (ℕ → Bool) := inferInstance
  have _h741 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact335 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact333 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact336 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact338 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact115 Shared03.fact73 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact339 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact72 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact340 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact74 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact76 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact343 : ¬(DiscreteTopology (sp3)) :=
  propLogic36 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact344 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact107 Shared03.fact68 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact345 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared03.fact44 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact346 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic55 _ _ _ Shared02.fact92 fact345 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact347 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact334 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact348 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact349 : ¬(CompactSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact47 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact350 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact75 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact351 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact350 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact352 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact46 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact353 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact354 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic49 _ _ _ Shared02.fact84 Shared03.fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact355 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h784 : Nonempty (ℕ → Bool) := inferInstance
  have _h785 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic156 _ _ _ _ _ Shared02.fact113 Shared03.fact72 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact356 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact355 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact357 : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared03.fact48 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact358 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic100 _ _ _ _ _ Shared03.fact49 Shared03.fact57 fact357 Shared03.fact65 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact359 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ _ Shared02.fact111 Shared03.fact71 Shared02.fact96 Shared03.fact69 fact358 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact360 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact356 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact361 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic51 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact362 : SecondCountableTopology (sp3) :=
  propLogic55 _ _ _ Shared02.fact74 Shared03.fact57 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact363 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h804 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h799 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact362 fact363 h804
  exact h799
private theorem fact365 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
private theorem fact366 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact88 fact365 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact367 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact89 fact367 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact369 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic5 _ _ _ _ fact367 Shared03.fact57 Shared03.fact51 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact370 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact87 fact369 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact371 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ Shared03.fact50 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact372 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact373 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic12 _ _ _ _ Shared03.fact57 fact372 fact369 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact374 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact120 fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact375 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact57 Shared03.fact48 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact376 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact111 Shared03.fact71 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact377 : ¬(PreconnectedSpace (sp0)) :=
  have _h828 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h831 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h831
  have h830 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h831
    exact (inferInstance))
  let : Nonempty ℕ := h830
  have _h829 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h834 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h837 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h837
  have h836 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h837
    exact (inferInstance))
  let : Nonempty ℕ := h836
  have _h835 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact379 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact67 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact381 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact380 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact382 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic146 _ _ _ Shared03.fact73 Shared03.fact420 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact383 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact72 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact384 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact74 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact385 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact76 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact386 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact58 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact387 : ¬(DiscreteTopology (sp0)) :=
  propLogic147 _ _ _ Shared03.fact59 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact388 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic146 _ _ _ Shared03.fact68 Shared03.fact401 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact389 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic146 _ _ _ fact345 Shared03.fact384 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact390 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact391 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact392 : ¬(CompactSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact393 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact75 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact394 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact393 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact395 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic147 _ _ _ Shared03.fact46 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact396 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic148 _ _ _ Shared03.fact394 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact397 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic149 _ _ _ Shared03.fact387 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact398 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h878 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h881 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h881
  have h880 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h881
    exact (inferInstance))
  let : Nonempty ℕ := h880
  have _h879 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic135 _ _ _ _ _ Shared03.fact72 Shared03.fact417 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact399 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact398 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact400 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic160 _ _ _ _ _ _ _ Shared03.fact57 Shared03.fact411 Shared03.fact405 Shared03.fact378 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact401 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact399 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact402 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic161 _ _ _ Shared03.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact403 : SecondCountableTopology (sp0) :=
  propLogic146 _ _ _ Shared03.fact57 Shared03.fact411 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact404 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic147 _ _ _ Shared03.fact60 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h896 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h891 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact403 fact404 h896
  exact h891
private theorem fact406 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic146 _ _ _ fact365 Shared03.fact376 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact407 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic146 _ _ _ fact367 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact408 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic146 _ _ _ fact369 Shared03.fact373 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact409 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic146 _ _ _ fact373 Shared03.fact425 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact410 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic146 _ _ _ Shared03.fact48 Shared03.fact369 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact411 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic146 _ _ _ Shared03.fact71 Shared03.fact413 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact412 : ¬(PreconnectedSpace (sp6)) :=
  have h911 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h911
  have _h910 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h911
    exact (inferInstance))
  have _h912 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic36 _ _ _ Shared02.fact11 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact413 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h916 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h916
  have _h915 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h916
    exact (inferInstance))
  have _h917 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact55 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact414 : ¬(LocallyConnectedSpace (sp6)) :=
  have h921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h921
  have _h920 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h921
    exact (inferInstance))
  have _h922 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact67 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact415 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic138 _ _ _ Shared02.fact10 Shared03.fact63 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact416 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact415 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact417 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic26 _ _ _ Shared03.fact419 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact418 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h932 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h932
  have _h931 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h932
    exact (inferInstance))
  have _h933 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact72 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact419 : ¬(TotallySeparatedSpace (sp6)) :=
  have h937 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h937
  have _h936 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h937
    exact (inferInstance))
  have _h938 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact74 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h942 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h942
  have _h941 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h942
    exact (inferInstance))
  have _h943 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact76 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact421 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h947 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h947
  have _h946 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h947
    exact (inferInstance))
  have _h948 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact58 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact422 : ¬(DiscreteTopology (sp6)) :=
  have h952 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h952
  have _h951 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h952
    exact (inferInstance))
  propLogic32 _ _ Shared03.fact59 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact423 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic26 _ _ _ Shared03.fact400 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact424 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have h958 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h958
  have _h957 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h958
    exact (inferInstance))
  have _h959 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic162 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact361 Shared03.fact399 fact345 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact425 : ¬(ContractibleSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact56 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact426 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic51 _ _ _ Shared02.fact35 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact427 : ¬(CompactSpace (sp6)) :=
  have h967 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h967
  have _h966 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h967
    exact (inferInstance))
  have _h968 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact47 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact428 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have h973 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h973
  have _h972 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h973
    exact (inferInstance))
  have _h974 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact75 («conditional_rule.product-weakly-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact429 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic14 _ _ fact428 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact430 : ¬(SigmaCompactSpace (sp6)) :=
  have h979 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h979
  have _h978 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h979
    exact (inferInstance))
  have _h980 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic41 _ _ _ Shared03.fact46 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact431 : TopologyByExample.NowhereLocallyCompactSpace (sp6) :=
  propLogic56 _ _ _ Shared03.fact69 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact432 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic41 _ _ _ Shared03.fact64 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact433 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h988 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h988
  have _h987 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h988
    exact (inferInstance))
  have _h989 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact399 Shared03.fact49 Shared03.fact65 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact434 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact433 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact435 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h995 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h995
  have _h994 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h995
    exact (inferInstance))
  have _h996 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic29 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact399 Shared03.fact362 Shared03.fact49 Shared03.fact57 Shared03.fact65 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact436 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact434 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact437 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h1002 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1002
  have _h1001 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1002
    exact (inferInstance))
  have _h1003 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic33 _ _ _ Shared03.fact70 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact438 : SecondCountableTopology (sp6) :=
  propLogic26 _ _ _ Shared03.fact410 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact439 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h1010 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1010
  have _h1009 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1010
    exact (inferInstance))
  have _h1011 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic33 _ _ _ Shared03.fact60 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h1013 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h1005 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact438 fact439 h1013
  exact h1005
private theorem fact441 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic163 _ _ _ _ _ _ _ _ Shared03.fact347 fact365 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact442 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic164 _ _ _ _ _ _ _ _ Shared03.fact347 fact367 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact443 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic26 _ _ _ Shared03.fact371 fact369 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact444 : CompletelyNormalSpace (sp6) :=
  have h1023 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1023
  have _h1022 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1023
    exact (inferInstance))
  propLogic42 _ _ _ Shared03.fact347 fact372 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact445 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic12 _ _ _ _ fact438 fact444 fact443 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact446 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic26 _ _ _ Shared03.fact368 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact447 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic26 _ _ _ Shared03.fact362 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact0, fact1, fact2, fact3, fact6, fact8, fact10, fact12, fact18, fact19, fact20, fact22, fact5, fact23, fact24, fact25, fact27, fact28, fact37, fact38, fact39, fact40, fact47, fact48, fact49, fact53, fact52, fact54, fact55, fact57, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact5) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact53) (dec_false fact52) (dec_false fact54) (dec_false fact55) (dec_true fact57) (dec_true fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact62, fact63⟩, realises1⟩
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact64, fact65, fact66, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact68, fact77, fact78, fact79, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact92, fact91, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact68) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact92) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨fact97, fact98⟩, realises8⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact100, fact102, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact113, fact114, fact115, fact120, fact122, fact124, fact125, fact127, fact116, fact128, fact129, fact131, fact132, fact136, fact137, fact139, fact141, fact142, fact119, fact143, fact144, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_true fact116) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact142) (dec_false fact119) (dec_false fact143) (dec_true fact144) (dec_true fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact134, fact149⟩, realises16⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact150, fact151, fact152, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact154, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact179, fact178, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_false fact154) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact179) (dec_false fact178) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_true fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact184, fact185⟩, realises21⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact186, fact187, fact188, fact189, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact190, fact199, fact200, fact201, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact215, fact214, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact190) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact220, fact221⟩, realises31⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨fact99, fact101, fact103, fact222, fact223, fact7, fact9, fact11, fact17, fact112, fact161, fact21, fact4, fact121, fact123, fact32, fact45, fact33, fact36, fact34, fact224, fact225, fact46, fact226, fact138, fact140, fact51, fact16, fact15, fact56, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact222) (dec_false fact223) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact17) (dec_false fact112) (dec_false fact161) (dec_false fact21) (dec_false fact4) (dec_false fact121) (dec_false fact123) (dec_true fact32) (dec_true fact45) (dec_true fact33) (dec_false fact36) (dec_false fact34) (dec_false fact224) (dec_false fact225) (dec_false fact46) (dec_false fact226) (dec_false fact138) (dec_false fact140) (dec_false fact51) (dec_false fact16) (dec_false fact15) (dec_true fact56) (dec_true fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨fact30, fact41⟩, realises37⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact227, fact228, fact229, fact230, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact231, fact240, fact241, fact242, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact231) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact245) (dec_true fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact260, fact261⟩, realises44⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact262, fact263, fact264, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact266, fact275, fact276, fact277, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact266) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293) (dec_true fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact295, fact296⟩, realises46⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact297, fact298, fact299, fact300, fact303, fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact303) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact331, fact332⟩, realises65⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact346, fact347, fact348, fact349, fact351, fact352, fact353, fact354, fact355, fact356, fact359, fact360, fact361, fact364, fact363, fact366, fact368, fact370, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact364) (dec_false fact363) (dec_true fact366) (dec_true fact368) (dec_true fact370) (dec_true fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact375, fact376⟩, realises81⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact405, fact404, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact405) (dec_false fact404) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact410, fact411⟩, realises82⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact440, fact439, fact441, fact442, fact443, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact440) (dec_false fact439) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_true fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact446, fact447⟩, realises83⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
