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
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → ℕ) := by
  have h2 : Nonempty (ℕ → ℕ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.CompactCubes := by
  have h4 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp7)) :=
  have _h3 : Nonempty (ℕ → ℕ) := condition0
  have _h5 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h8 : Nonempty (ℕ → ℕ) := condition0
  have _h9 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic48 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact11 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact13 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact15 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
private theorem fact16 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
private theorem fact17 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
private theorem fact18 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact19 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic25 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact22 : ¬(DiscreteTopology (sp7)) :=
  propLogic44 _ _ _ Shared00.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
private theorem fact24 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ fact23 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact25 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact26 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact27 : ¬(CompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact28 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact29 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact30 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
private theorem fact31 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
private theorem fact32 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
private theorem fact33 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
private theorem fact34 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
private theorem fact36 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h60 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic5 _ _ fact35 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic72 _ _ _ _ _ fact30 fact32 fact34 fact36 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
private theorem fact38 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic53 _ _ _ Shared00.fact45 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h67 : Nonempty (ℕ → ℕ) := condition0
  have _h68 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic167 _ _ _ _ _ Shared00.fact43 fact11 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact42 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
private theorem fact43 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
private theorem fact44 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
private theorem fact45 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact46 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic9 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic157 _ _ _ _ _ _ _ _ _ _ Shared00.fact19 fact42 Shared00.fact22 fact46 fact47 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact50 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic55 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact51 : SecondCountableTopology (sp7) :=
  propLogic57 _ _ _ Shared00.fact28 fact15 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic48 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h93 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h88 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact51 fact53 h93
  exact h88
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact56 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact17 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact57 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
private theorem fact58 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic57 _ _ _ Shared00.fact25 fact57 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact59 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact60 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact61 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic19 _ _ _ _ fact15 fact60 fact57 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact62 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic57 _ _ _ Shared00.fact57 fact61 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact63 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic57 _ _ _ Shared00.fact6 fact31 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact64 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic57 _ _ _ Shared00.fact19 fact42 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact65 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty TopologyByExample.MetricFan := by
  have h113 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h113
private theorem fact67 : ¬(PreconnectedSpace (sp1)) :=
  have _h114 : Nonempty TopologyByExample.MetricFan := condition66
  have _h115 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact65 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact69 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h120 : Nonempty TopologyByExample.MetricFan := condition66
  have _h121 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact68 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact70 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
private theorem fact71 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h124 : Nonempty TopologyByExample.MetricFan := condition66
  have _h125 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact70 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact72 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic139 _ _ _ Shared01.fact170 fact36 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact73 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact74 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h132 : Nonempty TopologyByExample.MetricFan := condition66
  have _h133 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact9 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact75 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h136 : Nonempty TopologyByExample.MetricFan := condition66
  have _h137 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact11 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact76 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h140 : Nonempty TopologyByExample.MetricFan := condition66
  have _h141 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact13 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact77 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h144 : Nonempty TopologyByExample.MetricFan := condition66
  have _h145 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact19 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact78 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic71 _ _ _ fact78 fact11 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h152 : Nonempty TopologyByExample.MetricFan := condition66
  have _h153 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic48 _ _ _ fact79 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact81 : ¬(DiscreteTopology (sp1)) :=
  have _h156 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic40 _ _ Shared01.fact159 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h159 : Nonempty TopologyByExample.MetricFan := condition66
  have _h160 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic41 _ _ _ fact23 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact83 : SigmaCompactSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact169 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact84 : RegularSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact165 fact44 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact85 : T1Space (sp1) :=
  propLogic34 _ _ _ Shared01.fact172 fact78 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact86 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h170 : Nonempty TopologyByExample.MetricFan := condition66
  have _h171 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic41 _ _ _ fact18 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact87 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic81 _ _ _ _ _ fact83 fact84 fact85 fact86 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp1)))
private theorem fact88 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact89 : ¬(ContractibleSpace (sp1)) :=
  propLogic48 _ _ _ fact88 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact90 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact91 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic41 _ _ _ fact90 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact92 : ¬(CompactSpace (sp1)) :=
  have _h183 : Nonempty TopologyByExample.MetricFan := condition66
  have _h184 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic44 _ _ _ Shared01.fact149 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact93 : ¬(LocallyCompactSpace (sp1)) :=
  have _h187 : Nonempty TopologyByExample.MetricFan := condition66
  have _h188 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic55 _ _ _ Shared01.fact145 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact94 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact164 fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact95 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic48 _ _ _ fact35 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact96 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h196 : Nonempty TopologyByExample.MetricFan := condition66
  have _h197 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic44 _ _ _ Shared01.fact148 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic119 _ _ _ fact96 fact94 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact99 : SecondCountableTopology (sp1) :=
  propLogic34 _ _ _ Shared01.fact167 fact15 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact100 : T2Space (sp1) :=
  propLogic34 _ _ _ Shared01.fact171 fact30 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic50 _ _ _ _ _ fact83 fact99 fact100 fact93 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
private theorem fact104 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h211 : Nonempty TopologyByExample.MetricFan := condition66
  have _h212 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic41 _ _ _ fact103 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h216 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h215 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact15 fact52 h216
  exact h215
private theorem fact106 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h217 : Nonempty TopologyByExample.MetricFan := condition66
  have _h218 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic46 _ _ _ _ _ fact33 fact105 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact107 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h221 : Nonempty TopologyByExample.MetricFan := condition66
  have _h222 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic41 _ _ _ fact52 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact108 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h225 : Nonempty TopologyByExample.MetricFan := condition66
  have _h226 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic41 _ _ _ fact17 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact109 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact156 fact57 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact110 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact151 fact43 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact111 : PerfectlyNormalSpace (sp1) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp1)))
private theorem fact112 : CompletelyNormalSpace (sp1) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp1)))
private theorem fact113 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic19 _ _ _ _ fact99 fact112 fact109 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp1)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact152 fact31 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic34 _ _ _ Shared01.fact168 fact42 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact116 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact117 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact118 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp7) := by
  have h254 : Nonempty (ℕ → ℕ) := condition0
  let : Nonempty (ℕ → ℕ) := h254
  have h253 : Nonempty (sp7) := inferInstance
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty Bool := by
  have h257 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h257
  have h256 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h257
    exact (inferInstance))
  exact h256
private theorem fact124 : ¬(PreconnectedSpace (sp5)) :=
  have _h255 : Nonempty (sp7) := condition122
  have _h258 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h261 : Nonempty (sp7) := condition122
  have _h262 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact126 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic92 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact127 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact128 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic92 _ _ _ fact7 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Bool)))
private theorem fact129 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic92 _ _ _ fact10 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact131 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic92 _ _ _ fact12 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact132 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic92 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Bool)))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact20 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact134 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic92 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Bool)))
private theorem fact135 : ¬(DiscreteTopology (sp5)) :=
  propLogic92 _ _ _ fact22 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Bool)))
private theorem fact136 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic92 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Bool)))
private theorem fact137 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact138 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact139 : ¬(CompactSpace (sp5)) :=
  propLogic92 _ _ _ fact27 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact140 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic92 _ _ _ fact28 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact141 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic92 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact142 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic94 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact143 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic102 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h301 : Nonempty (sp7) := condition122
  have _h302 : Nonempty Bool := condition123
  propLogic125 _ _ _ fact4 Shared03.fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ fact64 Shared03.fact69 fact39 Shared03.fact40 fact48 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Bool)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic118 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact149 : SecondCountableTopology (sp5) :=
  propLogic91 _ _ _ fact51 Shared03.fact68 («conditional_rule.sum-second-countable» (X := (sp7)) (Y := (Bool)))
private theorem fact150 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic92 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h317 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h312 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact149 fact150 h317
  exact h312
private theorem fact152 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic92 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ fact56 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact154 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic91 _ _ _ fact58 Shared03.fact51 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact155 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic91 _ _ _ fact62 Shared03.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact156 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic91 _ _ _ fact63 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Bool)))
private theorem fact157 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic91 _ _ _ fact64 Shared03.fact69 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Bool)))
private theorem fact158 : ¬(PreconnectedSpace (sp2)) :=
  have _h331 : Nonempty TopologyByExample.MetricFan := condition66
  have _h332 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact159 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h335 : Nonempty TopologyByExample.MetricFan := condition66
  have _h336 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact160 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact70 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact161 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact162 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic48 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact165 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact166 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact168 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic48 _ _ _ fact79 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact169 : ¬(DiscreteTopology (sp2)) :=
  propLogic48 _ _ _ fact118 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact170 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ fact23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact171 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact159 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact172 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact173 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared01.fact149 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact174 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared01.fact145 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact175 : SigmaCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared01.fact169 fact34 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact176 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic48 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact177 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic168 _ _ _ Shared01.fact162 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact178 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h375 : Nonempty TopologyByExample.MetricFan := condition66
  have _h376 : Nonempty TopologyByExample.CompactCubes := condition1
  propLogic167 _ _ _ _ _ Shared01.fact173 fact11 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact179 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact180 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic169 _ _ _ _ _ _ _ Shared01.fact167 fact15 Shared01.fact150 Shared01.fact159 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact181 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact182 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic41 _ _ _ fact103 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact183 : SecondCountableTopology (sp2) :=
  propLogic57 _ _ _ Shared01.fact167 fact15 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact184 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h391 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h386 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact183 fact184 h391
  exact h386
private theorem fact186 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact187 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact17 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact188 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared01.fact156 fact57 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact189 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic57 _ _ _ Shared01.fact175 fact61 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact190 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic57 _ _ _ Shared01.fact152 fact31 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact191 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic57 _ _ _ Shared01.fact168 fact42 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty ℕ := by
  have h407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h407
  have h406 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h407
    exact (inferInstance))
  exact h406
private theorem fact193 : ¬(PreconnectedSpace (sp10)) :=
  have _h405 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h408 : Nonempty ℕ := condition192
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact194 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h411 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h412 : Nonempty ℕ := condition192
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact195 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic92 _ _ _ fact70 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact196 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact193 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact197 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic92 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact198 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic92 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact200 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic92 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact201 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic92 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact202 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic92 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic92 _ _ _ fact79 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact204 : ¬(DiscreteTopology (sp10)) :=
  propLogic92 _ _ _ fact118 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact205 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic92 _ _ _ fact23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact206 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact207 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact208 : ¬(CompactSpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact98 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact209 : LocallyCompactSpace (sp10) :=
  propLogic91 _ _ _ fact46 Shared03.fact158 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact210 : SigmaCompactSpace (sp10) :=
  propLogic91 _ _ _ fact34 Shared03.fact178 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic92 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact212 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic102 _ _ _ Shared03.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h451 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h452 : Nonempty ℕ := condition192
  propLogic125 _ _ _ fact70 Shared03.fact157 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ fact42 Shared03.fact116 fact35 Shared03.fact79 fact47 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic116 _ _ _ fact103 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact218 : SecondCountableTopology (sp10) :=
  propLogic91 _ _ _ fact15 Shared03.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact219 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic92 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h467 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * -
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h462 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact218 fact219 h467
  exact h462
private theorem fact221 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic92 _ _ _ fact18 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic92 _ _ _ fact17 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact223 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic91 _ _ _ fact57 Shared03.fact93 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact224 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic91 _ _ _ fact61 Shared03.fact123 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic91 _ _ _ fact31 Shared03.fact129 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact226 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic91 _ _ _ fact42 Shared03.fact116 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact227 : ¬(PreconnectedSpace (sp8)) :=
  have _h481 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h482 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h485 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h486 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact229 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic44 _ _ _ fact70 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact227 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact231 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic44 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic44 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact234 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic44 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact235 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic44 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic44 _ _ _ fact79 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact238 : ¬(DiscreteTopology (sp8)) :=
  propLogic44 _ _ _ fact118 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic44 _ _ _ fact23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact240 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact241 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact227 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact242 : CompactSpace (sp8) :=
  propLogic57 _ _ _ fact33 Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact243 : LocallyCompactSpace (sp8) :=
  propLogic57 _ _ _ fact46 Shared03.fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact244 : SigmaCompactSpace (sp8) :=
  propLogic57 _ _ _ fact34 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic44 _ _ _ fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact246 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic61 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h525 : Nonempty TopologyByExample.CompactCubes := condition1
  have _h526 : Nonempty Bool := condition123
  propLogic137 _ _ _ fact70 Shared03.fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ fact42 Shared03.fact69 fact35 Shared03.fact40 fact47 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact251 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic55 _ _ _ fact103 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact252 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ fact33 Shared03.fact39 fact105 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic44 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic44 _ _ _ fact18 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic44 _ _ _ fact17 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact256 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic57 _ _ _ fact57 Shared03.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact257 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic57 _ _ _ fact61 Shared03.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact258 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic57 _ _ _ fact31 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact259 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic57 _ _ _ fact42 Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition260 : Nonempty (ℕ → Bool) := by
  have h553 : Nonempty (ℕ → Bool) := inferInstance
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition261 : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h555 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h555
private theorem fact262 : ¬(PreconnectedSpace (sp3)) :=
  have _h554 : Nonempty (ℕ → Bool) := condition260
  have _h556 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact263 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h559 : Nonempty (ℕ → Bool) := condition260
  have _h560 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact264 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact160 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact265 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact266 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact265 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact267 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact185 Shared00.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact268 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact135 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact269 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact137 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact138 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact271 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact173 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact272 : ¬(DiscreteTopology (sp3)) :=
  propLogic44 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact273 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic57 _ _ _ Shared02.fact54 Shared00.fact131 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact274 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared00.fact105 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact275 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic57 _ _ _ Shared02.fact40 fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact276 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact277 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact262 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact278 : ¬(CompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact108 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact279 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact129 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact280 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared00.fact107 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact281 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact166 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact282 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic53 _ _ _ Shared03.fact140 Shared00.fact125 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact283 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h601 : Nonempty (ℕ → Bool) := condition260
  have _h602 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic167 _ _ _ _ _ Shared03.fact180 Shared00.fact135 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact284 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact285 : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared00.fact109 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic120 _ _ _ _ _ Shared00.fact110 Shared00.fact118 fact285 Shared00.fact126 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact287 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic170 _ _ _ _ _ _ _ _ _ _ Shared03.fact176 Shared00.fact134 Shared03.fact156 Shared00.fact132 fact286 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact288 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact289 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact290 : SecondCountableTopology (sp3) :=
  propLogic57 _ _ _ Shared03.fact136 Shared00.fact118 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact291 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic48 _ _ _ Shared00.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h621 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h616 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact290 fact291 h621
  exact h616
private theorem fact293 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic57 _ _ _ Shared02.fact36 fact293 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact295 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact296 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic57 _ _ _ Shared02.fact37 fact295 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact297 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic22 _ _ _ _ fact295 Shared00.fact118 Shared00.fact112 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact298 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact144 fact297 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact299 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ Shared00.fact111 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact300 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact301 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic19 _ _ _ _ Shared00.fact118 fact300 fact297 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic57 _ _ _ Shared02.fact67 fact301 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact128 Shared00.fact109 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact176 Shared00.fact134 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact305 : ¬(PreconnectedSpace (sp6)) :=
  have _h645 : Nonempty ℕ := condition192
  have _h646 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic44 _ _ _ Shared02.fact78 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h649 : Nonempty ℕ := condition192
  have _h650 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact116 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact307 : ¬(LocallyConnectedSpace (sp6)) :=
  have _h653 : Nonempty ℕ := condition192
  have _h654 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact130 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact308 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic139 _ _ _ Shared02.fact77 Shared00.fact124 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact309 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact310 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact186 Shared00.fact136 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact311 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h663 : Nonempty ℕ := condition192
  have _h664 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact135 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact312 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h667 : Nonempty ℕ := condition192
  have _h668 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact137 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h671 : Nonempty ℕ := condition192
  have _h672 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact138 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h675 : Nonempty ℕ := condition192
  have _h676 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact119 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact315 : ¬(DiscreteTopology (sp6)) :=
  have _h679 : Nonempty ℕ := condition192
  propLogic40 _ _ Shared00.fact120 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact316 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic34 _ _ _ Shared02.fact101 Shared00.fact131 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact317 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h684 : Nonempty ℕ := condition192
  have _h685 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic171 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact85 Shared03.fact183 fact274 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact318 : ¬(ContractibleSpace (sp6)) :=
  propLogic48 _ _ _ Shared00.fact117 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic55 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact320 : ¬(CompactSpace (sp6)) :=
  have _h692 : Nonempty ℕ := condition192
  have _h693 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact108 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact321 : ¬(LocallyCompactSpace (sp6)) :=
  have _h696 : Nonempty ℕ := condition192
  have _h697 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic41 _ _ _ Shared00.fact129 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact322 : ¬(SigmaCompactSpace (sp6)) :=
  have _h700 : Nonempty ℕ := condition192
  have _h701 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic48 _ _ _ Shared00.fact107 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact323 : TopologyByExample.NowhereLocallyCompactSpace (sp6) :=
  propLogic61 _ _ _ Shared00.fact132 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact324 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic48 _ _ _ Shared00.fact125 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h708 : Nonempty ℕ := condition192
  have _h709 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared00.fact110 Shared00.fact126 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact327 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h714 : Nonempty ℕ := condition192
  have _h715 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic37 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared03.fact116 Shared00.fact110 Shared00.fact118 Shared00.fact126 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact329 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h720 : Nonempty ℕ := condition192
  have _h721 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic41 _ _ _ Shared00.fact133 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact330 : SecondCountableTopology (sp6) :=
  propLogic34 _ _ _ Shared03.fact120 Shared00.fact118 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h727 : Nonempty ℕ := condition192
  have _h728 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h730 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h723 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact330 fact331 h730
  exact h723
private theorem fact333 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic172 _ _ _ _ _ _ _ _ Shared03.fact79 fact293 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact334 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic173 _ _ _ _ _ _ _ _ Shared03.fact79 fact295 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact93 fact297 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact336 : CompletelyNormalSpace (sp6) :=
  have _h739 : Nonempty ℕ := condition192
  propLogic109 _ _ _ Shared03.fact79 fact300 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact337 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic19 _ _ _ _ fact330 fact336 fact335 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact338 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact129 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact339 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact116 Shared00.fact134 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition340 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h749 : Nonempty ℕ := condition192
  let : Nonempty ℕ := h749
  have h748 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h748
private theorem fact341 : ¬(PreconnectedSpace (sp0)) :=
  have _h747 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  have _h750 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition340
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact342 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h753 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  have _h754 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition340
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact343 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact130 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact344 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact345 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic152 _ _ _ Shared00.fact136 Shared02.fact502 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact347 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact135 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact348 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact137 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact119 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact351 : ¬(DiscreteTopology (sp0)) :=
  propLogic153 _ _ _ Shared00.fact120 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact352 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic152 _ _ _ Shared00.fact131 Shared02.fact492 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact353 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic152 _ _ _ fact274 Shared02.fact481 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact354 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact356 : ¬(CompactSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact357 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact358 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic153 _ _ _ Shared00.fact107 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact359 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic154 _ _ _ Shared02.fact490 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact360 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic155 _ _ _ Shared02.fact482 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h793 : Nonempty TopologyByExample.CompleteErdosInfinity := condition261
  have _h794 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition340
  propLogic145 _ _ _ _ _ Shared00.fact135 Shared02.fact499 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic174 _ _ _ _ _ _ _ Shared00.fact118 Shared02.fact494 Shared02.fact493 Shared02.fact477 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact364 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact365 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic175 _ _ _ Shared00.fact133 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact366 : SecondCountableTopology (sp0) :=
  propLogic152 _ _ _ Shared00.fact118 Shared02.fact494 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact367 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic153 _ _ _ Shared00.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h809 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h804 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact366 fact367 h809
  exact h804
private theorem fact369 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic152 _ _ _ fact293 Shared02.fact475 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact370 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic152 _ _ _ fact295 Shared02.fact479 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact371 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic152 _ _ _ fact297 Shared02.fact473 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact372 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic152 _ _ _ fact301 Shared02.fact504 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic152 _ _ _ Shared00.fact109 Shared02.fact471 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact374 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic152 _ _ _ Shared00.fact134 Shared02.fact496 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition375 : Nonempty TopologyByExample.CombSpace := by
  have h825 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition376 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h824 : Nonempty (ℕ → Bool) := condition260
  let : Nonempty (ℕ → Bool) := h824
  have h826 : Nonempty TopologyByExample.CombSpace := condition375
  let : Nonempty TopologyByExample.CombSpace := h826
  have h823 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h823
private theorem fact377 : ¬(PreconnectedSpace (sp4)) :=
  have _h827 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition376
  have _h828 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h831 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition376
  have _h832 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact379 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact381 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic92 _ _ _ Shared00.fact207 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact382 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact381 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact234 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact384 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact229 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact385 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact236 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact241 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact223 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact388 : ¬(DiscreteTopology (sp4)) :=
  propLogic92 _ _ _ Shared00.fact192 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact389 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact221 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact390 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact391 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact392 : CompactSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact143 Shared03.fact39 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact393 : LocallyCompactSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact216 Shared03.fact60 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact394 : SigmaCompactSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact228 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact396 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic102 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h871 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition376
  have _h872 : Nonempty Bool := condition123
  propLogic125 _ _ _ Shared00.fact219 Shared03.fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact398 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact397 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact399 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ Shared00.fact226 Shared03.fact69 Shared00.fact208 Shared03.fact40 Shared00.fact176 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact400 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact401 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact402 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic146 _ _ _ _ _ Shared00.fact143 Shared03.fact39 Shared00.fact210 («conditional_rule.sum-linearly-orderable-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact403 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic92 _ _ _ Shared00.fact194 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact404 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact189 Shared03.fact52 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact405 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact195 Shared03.fact53 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact406 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact186 Shared03.fact51 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact407 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact237 Shared03.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact150 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact409 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic91 _ _ _ Shared00.fact226 Shared03.fact69 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact410 : ¬(PreconnectedSpace (sp9)) :=
  have _h899 : Nonempty TopologyByExample.CombSpace := condition375
  have _h900 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact411 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h903 : Nonempty TopologyByExample.CombSpace := condition375
  have _h904 : Nonempty Bool := condition123
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact412 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact25 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact413 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact414 : T1Space (sp9) :=
  propLogic57 _ _ _ Shared01.fact20 Shared03.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact415 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact416 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic0 _ _ _ fact414 fact415 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact417 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact418 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact44 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact420 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact421 : ¬(DiscreteTopology (sp9)) :=
  propLogic44 _ _ _ Shared01.fact26 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact422 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact423 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic57 _ _ _ Shared01.fact21 Shared03.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact424 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact425 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact426 : CompactSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact1 Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact427 : LocallyCompactSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact33 Shared03.fact60 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact428 : SigmaCompactSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact18 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact429 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact34 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact430 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic61 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact431 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h945 : Nonempty TopologyByExample.CombSpace := condition375
  have _h946 : Nonempty Bool := condition123
  propLogic137 _ _ _ Shared01.fact25 Shared03.fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact432 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact431 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact433 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared01.fact40 Shared03.fact69 Shared01.fact29 Shared03.fact40 Shared01.fact17 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact434 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact435 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic55 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact436 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic147 _ _ _ _ _ Shared01.fact1 Shared03.fact39 Shared01.fact32 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact437 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic44 _ _ _ Shared01.fact27 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact438 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact22 Shared03.fact52 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact439 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact23 Shared03.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact440 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact24 Shared03.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact441 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact43 Shared03.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact442 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact7 Shared03.fact41 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact443 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic57 _ _ _ Shared01.fact40 Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact2, fact3, fact4, fact5, fact8, fact10, fact12, fact14, fact20, fact21, fact22, fact24, fact7, fact25, fact26, fact27, fact28, fact29, fact38, fact39, fact40, fact41, fact48, fact49, fact50, fact54, fact53, fact55, fact56, fact58, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact7) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact54) (dec_false fact53) (dec_false fact55) (dec_false fact56) (dec_true fact58) (dec_true fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact63, fact64⟩, realises57⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact67, fact69, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact81, fact82, fact87, fact89, fact91, fact92, fact93, fact83, fact94, fact95, fact97, fact98, fact101, fact102, fact104, fact106, fact107, fact86, fact108, fact109, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact83) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact86) (dec_false fact108) (dec_true fact109) (dec_true fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact114, fact115⟩, realises59⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨fact65, fact68, fact70, fact116, fact117, fact9, fact11, fact13, fact19, fact79, fact118, fact23, fact6, fact88, fact90, fact33, fact46, fact34, fact37, fact35, fact119, fact120, fact47, fact121, fact103, fact105, fact52, fact18, fact17, fact57, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false fact65) (dec_false fact68) (dec_false fact70) (dec_false fact116) (dec_false fact117) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact19) (dec_false fact79) (dec_false fact118) (dec_false fact23) (dec_false fact6) (dec_false fact88) (dec_false fact90) (dec_true fact33) (dec_true fact46) (dec_true fact34) (dec_false fact37) (dec_false fact35) (dec_false fact119) (dec_false fact120) (dec_false fact47) (dec_false fact121) (dec_false fact103) (dec_false fact105) (dec_false fact52) (dec_false fact18) (dec_false fact17) (dec_true fact57) (dec_true fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨fact31, fact42⟩, realises62⟩
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact124, fact125, fact126, fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact128, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact151, fact150, fact152, fact153, fact154, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact128) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact151) (dec_false fact150) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨fact156, fact157⟩, realises63⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact158, fact159, fact160, fact161, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact162, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact185, fact184, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact162) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact185) (dec_false fact184) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact190, fact191⟩, realises65⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact193, fact194, fact195, fact196, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact197, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact220, fact219, fact221, fact222, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact197) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact220) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact225, fact226⟩, realises67⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact227, fact228, fact229, fact230, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact231, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact231) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact258, fact259⟩, realises69⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact287, fact288, fact289, fact292, fact291, fact294, fact296, fact298, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact292) (dec_false fact291) (dec_true fact294) (dec_true fact296) (dec_true fact298) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact303, fact304⟩, realises105⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact332, fact331, fact333, fact334, fact335, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact332) (dec_false fact331) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact338, fact339⟩, realises125⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact368, fact367, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact368) (dec_false fact367) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact373, fact374⟩, realises129⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact377, fact378, fact379, fact380, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact381, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact381) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact408, fact409⟩, realises138⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact410, fact411, fact412, fact413, fact416, fact415, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact416) (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_true fact440) (dec_true fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact442, fact443⟩, realises140⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
