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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesExamples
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
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h6 : Nonempty (ℕ → ℕ) := inferInstance
  have _h7 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic63 _ _ _ Shared01.fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic51 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic52 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact12 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact14 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
private theorem fact15 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
private theorem fact17 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact18 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic11 _ _ _ fact15 fact17 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact20 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic51 _ _ _ fact20 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact22 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact23 : ¬(DiscreteTopology (sp7)) :=
  propLogic51 _ _ _ fact22 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact24 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic52 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact26 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(CompactSpace (sp7)) :=
  propLogic51 _ _ _ fact28 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact31 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ fact30 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact32 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact33 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact34 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic51 _ _ _ fact33 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact35 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
private theorem fact37 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
private theorem fact38 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
private theorem fact39 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact40 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
private theorem fact41 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h72 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic8 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
private theorem fact42 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic22 _ _ _ _ _ fact35 fact37 fact39 fact41 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic52 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact44 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic69 _ _ _ _ Shared01.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic70 _ _ fact44 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic57 _ _ _ fact45 fact40 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact47 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact35 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h85 : Nonempty (ℕ → ℕ) := inferInstance
  have _h86 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic141 _ _ _ _ _ fact47 fact10 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact50 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact14 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact51 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
private theorem fact52 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
private theorem fact53 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
private theorem fact54 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact55 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic135 _ _ _ _ _ _ _ _ _ _ fact50 fact51 fact44 fact55 fact56 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact59 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact60 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact59 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic60 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact62 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact63 : SecondCountableTopology (sp7) :=
  propLogic54 _ _ _ fact62 fact14 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
private theorem fact65 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic52 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h117 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h110 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact63 fact65 h117
  exact h110
private theorem fact67 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic52 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact69 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact32 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact70 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact71 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
private theorem fact72 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic54 _ _ _ fact70 fact71 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact73 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact25 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact74 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact75 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact76 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ _ fact62 fact75 fact70 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact77 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact78 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
private theorem fact79 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic13 _ _ _ _ fact14 fact78 fact71 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact80 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic54 _ _ _ fact76 fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic54 _ _ _ fact81 fact36 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic54 _ _ _ fact50 fact51 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact84 : ¬(PreconnectedSpace (sp5)) :=
  have h152 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h152
  have _h151 : Nonempty (sp7) := inferInstance
  have h154 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h154
  have _h153 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h154
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact85 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h158 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h158
  have _h157 : Nonempty (sp7) := inferInstance
  have h160 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h160
  have _h159 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h160
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact86 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic66 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact88 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic66 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Bool)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact88 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact90 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact91 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact92 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic66 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Bool)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Bool)))
private theorem fact95 : ¬(DiscreteTopology (sp5)) :=
  propLogic66 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Bool)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic66 _ _ _ fact25 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Bool)))
private theorem fact97 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact99 : ¬(CompactSpace (sp5)) :=
  propLogic66 _ _ _ fact29 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact100 : ¬(WeaklyLocallyCompactSpace (sp5)) :=
  propLogic66 _ _ _ fact31 («conditional_rule.sum-weakly-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact101 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic7 _ _ fact100 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp5)))
private theorem fact102 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic66 _ _ _ fact34 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact103 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact104 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic75 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h202 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h202
  have _h201 : Nonempty (sp7) := inferInstance
  have h204 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h204
  have _h203 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h204
    exact (inferInstance))
  propLogic76 _ _ _ fact3 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Bool)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ _ fact83 Shared02.fact69 fact46 Shared02.fact36 fact57 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact109 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact110 : SecondCountableTopology (sp5) :=
  propLogic65 _ _ _ fact63 Shared02.fact68 («conditional_rule.sum-second-countable» (X := (sp7)) (Y := (Bool)))
private theorem fact111 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic66 _ _ _ fact65 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h219 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h214 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact110 fact111 h219
  exact h214
private theorem fact113 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic66 _ _ _ fact67 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ fact68 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact115 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic65 _ _ _ fact72 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact116 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ fact80 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic65 _ _ _ fact82 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Bool)))
private theorem fact118 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic65 _ _ _ fact83 Shared02.fact69 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Bool)))
private theorem fact119 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
private theorem fact120 : ¬(PreconnectedSpace (sp1)) :=
  have _h233 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h234 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact119 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact121 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact122 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h239 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h240 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact121 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact123 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
private theorem fact124 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h243 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h244 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact123 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic111 _ _ _ Shared01.fact142 fact41 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact126 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact127 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h251 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h252 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact128 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h255 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h256 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact129 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h259 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h260 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h263 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h264 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact18 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact131 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic19 _ _ _ fact131 fact10 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact133 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h271 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h272 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ _ fact132 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact134 : ¬(DiscreteTopology (sp1)) :=
  have _h275 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic96 _ _ Shared01.fact130 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact135 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h278 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h279 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic117 _ _ _ fact24 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact136 : SigmaCompactSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact141 fact39 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact137 : RegularSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact137 fact53 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact138 : T1Space (sp1) :=
  propLogic31 _ _ _ Shared01.fact144 fact131 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact139 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h289 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h290 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic117 _ _ _ fact17 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic46 _ _ _ _ _ fact136 fact137 fact138 fact139 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp1)))
private theorem fact141 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact142 : ¬(ContractibleSpace (sp1)) :=
  propLogic52 _ _ _ fact141 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact119 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact144 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic117 _ _ _ fact143 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact145 : ¬(CompactSpace (sp1)) :=
  have _h302 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h303 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic51 _ _ _ Shared01.fact120 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact146 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h307 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h308 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic51 _ _ _ Shared01.fact119 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact147 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic57 _ _ _ Shared01.fact136 fact42 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact149 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic52 _ _ _ fact40 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact150 : T2Space (sp1) :=
  propLogic31 _ _ _ Shared01.fact143 fact35 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact151 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic99 _ _ _ _ fact150 fact147 fact148 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact152 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact153 : SecondCountableTopology (sp1) :=
  propLogic31 _ _ _ Shared01.fact139 fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact123 fact36 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact155 : BaireSpace (sp1) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic139 _ _ _ _ _ _ fact136 fact153 fact150 fact155 fact147 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact157 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
private theorem fact159 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h332 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h333 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic117 _ _ _ fact158 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h337 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h336 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact14 fact64 h337
  exact h336
private theorem fact161 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h338 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h339 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic126 _ _ _ _ _ fact38 fact160 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h342 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h343 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic117 _ _ _ fact64 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact163 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h346 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h347 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic117 _ _ _ fact16 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact164 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact127 fact71 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact165 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact122 fact52 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact166 : PerfectlyNormalSpace (sp1) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp1)))
private theorem fact167 : CompletelyNormalSpace (sp1) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp1)))
private theorem fact168 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic13 _ _ _ _ fact153 fact167 fact164 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp1)))
private theorem fact169 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic31 _ _ _ Shared01.fact140 fact51 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact170 : ¬(PreconnectedSpace (sp2)) :=
  have _h362 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h363 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact171 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h366 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h367 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact172 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact123 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact173 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact174 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic52 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact175 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact174 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact177 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact178 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact179 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact180 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic52 _ _ _ fact132 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact181 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact182 : ¬(DiscreteTopology (sp2)) :=
  propLogic52 _ _ _ fact181 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact183 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic52 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact184 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact185 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact170 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact186 : ¬(CompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact120 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact187 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ Shared01.fact119 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact188 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact189 : SigmaCompactSpace (sp2) :=
  propLogic54 _ _ _ Shared01.fact141 fact39 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic52 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact191 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic142 _ _ _ Shared01.fact134 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h410 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h411 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic141 _ _ _ _ _ Shared01.fact145 fact10 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic143 _ _ _ _ _ _ _ Shared01.fact139 fact14 Shared01.fact121 Shared01.fact130 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic117 _ _ _ fact158 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact197 : SecondCountableTopology (sp2) :=
  propLogic54 _ _ _ Shared01.fact139 fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact198 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic52 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h426 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h421 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact197 fact198 h426
  exact h421
private theorem fact200 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic52 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact201 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact202 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic54 _ _ _ Shared01.fact127 fact71 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact203 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic54 _ _ _ Shared01.fact147 fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic54 _ _ _ Shared01.fact123 fact36 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact205 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic54 _ _ _ Shared01.fact140 fact51 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact206 : ¬(PreconnectedSpace (sp10)) :=
  have _h440 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h442 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h442
  have _h441 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h442
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact207 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h445 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h447 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h447
  have _h446 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h447
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact208 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic66 _ _ _ fact123 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact209 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic7 _ _ fact206 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact210 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic66 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic8 _ _ fact210 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic66 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact213 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic66 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact214 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic66 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic66 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic66 _ _ _ fact132 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact217 : ¬(DiscreteTopology (sp10)) :=
  propLogic66 _ _ _ fact181 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic66 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact219 : ¬(ContractibleSpace (sp10)) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact220 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic8 _ _ fact206 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact221 : ¬(CompactSpace (sp10)) :=
  propLogic64 _ _ _ Shared01.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact222 : RegularSpace (sp10) :=
  propLogic65 _ _ _ fact53 Shared01.fact37 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact223 : WeaklyLocallyCompactSpace (sp10) :=
  propLogic65 _ _ _ fact54 Shared01.fact45 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact224 : LocallyCompactSpace (sp10) :=
  propLogic1 _ _ _ fact222 fact223 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp10)))
private theorem fact225 : SigmaCompactSpace (sp10) :=
  propLogic65 _ _ _ fact39 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic66 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact227 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic75 _ _ _ Shared01.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h490 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h492 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h492
  have _h491 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h492
    exact (inferInstance))
  propLogic76 _ _ _ fact123 Shared01.fact29 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact230 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ _ fact51 Shared01.fact14 fact40 Shared01.fact0 fact56 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact232 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic97 _ _ _ fact158 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact233 : SecondCountableTopology (sp10) :=
  propLogic65 _ _ _ fact14 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic66 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h507 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h502 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact233 fact234 h507
  exact h502
private theorem fact236 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact237 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic66 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact238 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic65 _ _ _ fact71 Shared01.fact18 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact239 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic65 _ _ _ fact79 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact240 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic65 _ _ _ fact36 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact241 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic65 _ _ _ fact51 Shared01.fact14 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact119 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact243 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact244 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact245 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact247 : ¬(PreconnectedSpace (sp8)) :=
  have _h529 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h531 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h531
  have _h530 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h531
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h534 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h536 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h536
  have _h535 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h536
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact249 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic51 _ _ _ fact123 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact251 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic51 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic8 _ _ fact251 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic51 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact254 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic51 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic51 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic51 _ _ _ fact132 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact258 : ¬(DiscreteTopology (sp8)) :=
  propLogic51 _ _ _ fact181 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic51 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact260 : ¬(ContractibleSpace (sp8)) :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact261 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic8 _ _ fact247 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact262 : CompactSpace (sp8) :=
  propLogic54 _ _ _ fact38 Shared02.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact263 : RegularSpace (sp8) :=
  propLogic54 _ _ _ fact53 Shared02.fact66 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact264 : WeaklyLocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ fact54 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact265 : LocallyCompactSpace (sp8) :=
  propLogic1 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp8)))
private theorem fact266 : SigmaCompactSpace (sp8) :=
  propLogic54 _ _ _ fact39 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic51 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact268 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic92 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h579 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h581 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h581
  have _h580 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h581
    exact (inferInstance))
  propLogic93 _ _ _ fact123 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact51 Shared02.fact69 fact40 Shared02.fact36 fact56 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic7 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact273 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic60 _ _ _ fact158 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact274 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ fact38 Shared02.fact40 fact160 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic51 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic51 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact277 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic51 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic54 _ _ _ fact71 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact279 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic54 _ _ _ fact79 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic54 _ _ _ fact36 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact281 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic54 _ _ _ fact51 Shared02.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact282 : ¬(PreconnectedSpace (sp4)) :=
  have h609 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h609
  have h610 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h610
  have _h608 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h612 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h612
  have _h611 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h612
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h616 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h616
  have h617 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h617
  have _h615 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h619 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h619
  have _h618 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h619
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact284 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact285 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h625 : Nonempty (ℕ → Bool) := inferInstance
  have _h626 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact284 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact286 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic66 _ _ _ fact285 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact37 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact289 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact290 : T1Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact291 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact292 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact293 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact294 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h646 : Nonempty (ℕ → Bool) := inferInstance
  have _h647 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ _ fact289 fact290 fact293 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact295 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic66 _ _ _ fact294 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact295 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact297 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h653 : Nonempty (ℕ → Bool) := inferInstance
  have _h654 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact298 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic66 _ _ _ fact297 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact299 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h659 : Nonempty (ℕ → Bool) := inferInstance
  have _h660 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact300 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic66 _ _ _ fact299 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact301 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h665 : Nonempty (ℕ → Bool) := inferInstance
  have _h666 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact302 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic66 _ _ _ fact301 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact303 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h671 : Nonempty (ℕ → Bool) := inferInstance
  have _h672 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic66 _ _ _ fact303 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h679 : Nonempty (ℕ → Bool) := inferInstance
  have _h680 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact305 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic66 _ _ _ fact306 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact308 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h685 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic96 _ _ fact292 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact309 : ¬(DiscreteTopology (sp4)) :=
  propLogic66 _ _ _ fact308 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h690 : Nonempty (ℕ → Bool) := inferInstance
  have _h691 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic117 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact311 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic66 _ _ _ fact310 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact312 : ¬(ContractibleSpace (sp4)) :=
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact313 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic8 _ _ fact282 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact314 : CompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact40 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact315 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact314 Shared03.fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact316 : CompactSpace (sp4) :=
  propLogic65 _ _ _ fact315 Shared02.fact40 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact317 : RegularSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact318 : RegularSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact317 Shared03.fact4 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact319 : RegularSpace (sp4) :=
  propLogic65 _ _ _ fact318 Shared02.fact66 («conditional_rule.sum-regular» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact320 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact321 : WeaklyLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact320 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact322 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic65 _ _ _ fact321 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact323 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact319 fact322 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact324 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact325 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact324 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact326 : SigmaCompactSpace (sp4) :=
  propLogic65 _ _ _ fact325 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact327 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact328 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic75 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact329 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h730 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h730
  have h731 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h731
  have _h729 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h733 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h733
  have _h732 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h733
    exact (inferInstance))
  propLogic76 _ _ _ fact285 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact331 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact332 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact331 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact333 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic51 _ _ _ fact293 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact334 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h747 : Nonempty (ℕ → Bool) := inferInstance
  have _h748 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ fact334 fact331 Shared03.fact11 Shared03.fact14 Shared03.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact336 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ _ fact332 Shared02.fact69 fact333 Shared02.fact36 fact335 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic74 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact339 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h757 : Nonempty (ℕ → Bool) := inferInstance
  have _h758 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact340 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic105 _ _ _ _ _ fact315 Shared02.fact40 fact339 («conditional_rule.sum-linearly-orderable-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h763 : Nonempty (ℕ → Bool) := inferInstance
  have _h764 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic117 _ _ _ Shared03.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic66 _ _ _ fact341 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact343 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact78 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact344 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic121 _ _ _ _ _ _ _ _ fact314 fact343 Shared03.fact1 Shared03.fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact345 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic65 _ _ _ fact344 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact346 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic122 _ _ _ _ _ _ _ _ fact314 fact343 Shared03.fact1 Shared03.fact22 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact347 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact346 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact348 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact349 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact350 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact349 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact351 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact350 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact352 : SecondCountableTopology (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact353 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact352 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact354 : T2Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact355 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact41 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact356 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact357 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic123 _ _ _ _ _ _ _ _ fact314 fact354 fact356 Shared03.fact1 Shared03.fact18 Shared03.fact8 fact352 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact358 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact359 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic13 _ _ _ _ fact353 fact358 fact350 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact359 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact288 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact362 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic65 _ _ _ fact361 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact363 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic65 _ _ _ fact332 Shared02.fact69 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact364 : ¬(PreconnectedSpace (sp9)) :=
  have _h808 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h810 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h810
  have _h809 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h810
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact365 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h813 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h815 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h815
  have _h814 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h815
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact366 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact367 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic7 _ _ fact364 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact368 : T1Space (sp9) :=
  propLogic54 _ _ _ Shared03.fact19 Shared02.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact369 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic26 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact371 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact372 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact375 : ¬(DiscreteTopology (sp9)) :=
  propLogic51 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact376 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact377 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic54 _ _ _ Shared03.fact20 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact378 : ¬(ContractibleSpace (sp9)) :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact379 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic8 _ _ fact364 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact380 : CompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact1 Shared02.fact40 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact381 : RegularSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact4 Shared02.fact66 («conditional_rule.sum-regular» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact382 : WeaklyLocallyCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact6 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact383 : LocallyCompactSpace (sp9) :=
  propLogic1 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp9)))
private theorem fact384 : SigmaCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact17 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact385 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic51 _ _ _ Shared03.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact386 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic92 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact387 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h860 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h862 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h862
  have _h861 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h862
    exact (inferInstance))
  propLogic93 _ _ _ Shared03.fact24 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact388 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact389 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared02.fact69 Shared03.fact28 Shared02.fact36 Shared03.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact390 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic7 _ _ fact388 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact391 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic60 _ _ _ Shared03.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact392 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact1 Shared02.fact40 Shared03.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact393 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic51 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact394 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact21 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact395 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact22 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact396 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact23 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact397 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact42 Shared02.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact7 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact399 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact39 Shared02.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact400 : ¬(PreconnectedSpace (sp3)) :=
  have _h889 : Nonempty (ℕ → Bool) := inferInstance
  have _h890 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact401 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h893 : Nonempty (ℕ → Bool) := inferInstance
  have _h894 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact402 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic51 _ _ _ fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact403 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact404 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact403 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact405 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact74 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact406 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic54 _ _ _ fact405 Shared02.fact29 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact407 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact28 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact408 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact30 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact32 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact410 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic51 _ _ _ fact305 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact411 : ¬(DiscreteTopology (sp3)) :=
  propLogic51 _ _ _ fact292 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact412 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact65 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact413 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic54 _ _ _ fact412 Shared02.fact24 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact414 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact415 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact416 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic54 _ _ _ fact414 fact415 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact417 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact401 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact400 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact419 : ¬(CompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact420 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact31 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact421 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic7 _ _ fact420 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact422 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact2 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact423 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact424 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic89 _ _ _ _ _ fact354 fact289 fact324 fact423 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact425 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic51 _ _ _ fact424 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact426 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic57 _ _ _ fact293 Shared02.fact20 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact427 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h945 : Nonempty (ℕ → Bool) := inferInstance
  have _h946 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic141 _ _ _ _ _ fact334 Shared02.fact28 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact428 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact427 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact429 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact317 fact320 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact430 : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared02.fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact431 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic41 _ _ _ _ _ Shared02.fact5 Shared02.fact13 fact430 Shared02.fact21 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact432 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact331 Shared02.fact27 fact429 Shared02.fact25 fact431 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact433 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact434 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact343 fact288 fact352 fact292 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact435 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic60 _ _ _ fact434 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact436 : SecondCountableTopology (sp3) :=
  propLogic54 _ _ _ fact352 Shared02.fact13 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact437 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic52 _ _ _ Shared02.fact16 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h969 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h964 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact436 fact437 h969
  exact h964
private theorem fact439 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact440 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
private theorem fact441 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic54 _ _ _ fact439 fact440 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact442 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact443 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact444 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ fact442 fact443 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact445 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic5 _ _ _ _ fact443 Shared02.fact13 Shared02.fact7 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact446 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic54 _ _ _ fact349 fact445 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact447 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h987 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h986 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact447 h987
    exact h986
private theorem fact449 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact352 fact448 fact349 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact450 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ Shared02.fact6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact451 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact452 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic13 _ _ _ _ Shared02.fact13 fact451 fact445 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact453 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ fact449 fact452 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic54 _ _ _ fact288 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact455 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic54 _ _ _ fact331 Shared02.fact27 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact456 : ¬(PreconnectedSpace (sp0)) :=
  have _h1001 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h1004 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1004
  have h1003 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1004
    exact (inferInstance))
  let : Nonempty ℕ := h1003
  have _h1002 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact457 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h1007 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h1010 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1010
  have h1009 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1010
    exact (inferInstance))
  let : Nonempty ℕ := h1009
  have _h1008 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact458 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact23 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact459 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact460 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact459 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact461 : Countable (OnePoint (ℕ)) :=
  propLogic134 _ _ Shared01.fact7 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact462 : T1Space (OnePoint (ℕ)) :=
  propLogic134 _ _ Shared01.fact42 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact463 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic30 _ _ _ fact461 fact462 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact464 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact463 Shared01.fact43 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact465 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic128 _ _ _ Shared02.fact29 fact464 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact466 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact28 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact467 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact30 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact32 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact469 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact14 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact470 : ¬(DiscreteTopology (sp0)) :=
  propLogic129 _ _ _ Shared02.fact15 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact471 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic134 _ _ Shared01.fact23 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact472 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic30 _ _ _ fact471 fact462 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact473 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact472 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
private theorem fact474 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact473 Shared01.fact36 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact475 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic128 _ _ _ Shared02.fact24 fact474 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact476 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic145 _ _ _ _ _ _ _ _ Shared01.fact22 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact477 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact476 Shared01.fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact478 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic128 _ _ _ fact415 fact477 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact479 : ¬(ContractibleSpace (sp0)) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact480 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic8 _ _ fact456 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact481 : ¬(CompactSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact482 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact31 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact483 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic7 _ _ fact482 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact484 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic129 _ _ _ Shared02.fact2 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact485 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact486 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic131 _ _ _ fact485 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact487 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic75 _ _ _ Shared01.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact488 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic132 _ _ _ fact487 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact489 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact472 Shared01.fact35 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact490 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h1077 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h1080 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1080
  have h1079 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1080
    exact (inferInstance))
  let : Nonempty ℕ := h1079
  have _h1078 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic107 _ _ _ _ _ Shared02.fact28 fact489 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact491 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact490 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1089 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1088 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic146 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact7 Shared01.fact0 h1089
    exact h1088
private theorem fact493 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic134 _ _ Shared01.fact15 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1092 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1087 : FirstCountableTopology (OnePoint (ℕ)) := propLogic28 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact492 fact493 h1092
    exact h1087
private theorem fact495 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic30 _ _ _ fact461 fact494 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact496 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact495 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact497 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact471 Shared01.fact23 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact498 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic106 _ _ Shared01.fact5 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact499 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic66 _ _ _ fact498 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact500 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic147 _ _ _ _ _ _ _ Shared02.fact13 fact496 fact497 fact499 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact501 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact491 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact502 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic148 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact503 : SecondCountableTopology (sp0) :=
  propLogic128 _ _ _ Shared02.fact13 fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact504 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic129 _ _ _ Shared02.fact16 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1111 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1106 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact503 fact504 h1111
  exact h1106
private theorem fact506 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic149 _ _ _ _ Shared01.fact41 Shared01.fact45 Shared01.fact19 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
private theorem fact507 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact506 Shared01.fact19 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact508 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic128 _ _ _ fact440 fact507 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact509 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic149 _ _ _ _ Shared01.fact41 Shared01.fact45 Shared01.fact20 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact510 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact509 Shared01.fact20 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact511 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic128 _ _ _ fact443 fact510 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact512 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic150 _ _ Shared01.fact18 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact513 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact512 Shared01.fact18 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact514 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic128 _ _ _ fact445 fact513 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact515 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic151 _ _ _ _ Shared01.fact41 Shared01.fact45 Shared01.fact44 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact516 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact515 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact517 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic128 _ _ _ fact452 fact516 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact518 : CompactSpace (OnePoint (ℕ)) :=
  propLogic152 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact519 : T2Space (OnePoint (ℕ)) :=
  propLogic153 _ _ _ Shared01.fact41 Shared01.fact45 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact520 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic154 _ _ _ _ Shared01.fact41 Shared01.fact45 Shared01.fact26 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact521 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic155 _ _ _ _ _ fact518 fact519 fact520 fact471 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact522 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ fact521 fact493 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact523 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact518 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact524 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact525 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact524 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact526 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic128 _ _ _ Shared02.fact4 fact525 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact527 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic134 _ _ Shared01.fact14 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact528 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact527 Shared01.fact14 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact529 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic128 _ _ _ Shared02.fact27 fact528 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact530 : ¬(PreconnectedSpace (sp6)) :=
  have h1162 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1162
  have _h1161 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1162
    exact (inferInstance))
  have _h1163 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic51 _ _ _ Shared01.fact11 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact531 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h1167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1167
  have _h1166 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1167
    exact (inferInstance))
  have _h1168 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact532 : ¬(LocallyConnectedSpace (sp6)) :=
  have h1172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1172
  have _h1171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1172
    exact (inferInstance))
  have _h1173 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact23 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact533 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic111 _ _ _ Shared01.fact10 Shared02.fact19 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact534 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact533 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact535 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact43 Shared02.fact29 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact536 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h1183 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1183
  have _h1182 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1183
    exact (inferInstance))
  have _h1184 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact28 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact537 : ¬(TotallySeparatedSpace (sp6)) :=
  have h1188 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1188
  have _h1187 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1188
    exact (inferInstance))
  have _h1189 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact30 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h1193 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1193
  have _h1192 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1193
    exact (inferInstance))
  have _h1194 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact32 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact539 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h1198 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1198
  have _h1197 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1198
    exact (inferInstance))
  have _h1199 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact14 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact540 : ¬(DiscreteTopology (sp6)) :=
  have h1203 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1203
  have _h1202 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1203
    exact (inferInstance))
  propLogic96 _ _ Shared02.fact15 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact541 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact36 Shared02.fact24 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact542 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have h1209 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1209
  have _h1208 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1209
    exact (inferInstance))
  have _h1210 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic156 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact7 Shared01.fact35 fact415 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact543 : ¬(ContractibleSpace (sp6)) :=
  propLogic52 _ _ _ Shared02.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact544 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic60 _ _ _ Shared01.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact545 : ¬(CompactSpace (sp6)) :=
  have h1218 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1218
  have _h1217 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1218
    exact (inferInstance))
  have _h1219 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact3 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact546 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  have h1224 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1224
  have _h1223 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1224
    exact (inferInstance))
  have _h1225 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact31 («conditional_rule.product-weakly-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact547 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic7 _ _ fact546 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact548 : ¬(SigmaCompactSpace (sp6)) :=
  have h1230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1230
  have _h1229 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1230
    exact (inferInstance))
  have _h1231 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic52 _ _ _ Shared02.fact2 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact549 : TopologyByExample.NowhereLocallyCompactSpace (sp6) :=
  propLogic92 _ _ _ Shared02.fact25 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact550 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic52 _ _ _ Shared02.fact20 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact551 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h1239 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1239
  have _h1238 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1239
    exact (inferInstance))
  have _h1240 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 Shared02.fact5 Shared02.fact21 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact552 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact551 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact553 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h1246 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1246
  have _h1245 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1246
    exact (inferInstance))
  have _h1247 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 Shared01.fact14 Shared02.fact5 Shared02.fact13 Shared02.fact21 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact554 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact552 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact555 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h1253 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1253
  have _h1252 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1253
    exact (inferInstance))
  have _h1254 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic117 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact556 : SecondCountableTopology (sp6) :=
  propLogic31 _ _ _ Shared01.fact39 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact557 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h1261 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1261
  have _h1260 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1261
    exact (inferInstance))
  have _h1262 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic117 _ _ _ Shared02.fact16 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h1264 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h1256 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact556 fact557 h1264
  exact h1256
private theorem fact559 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic157 _ _ _ _ _ _ _ _ Shared01.fact0 fact440 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact560 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic158 _ _ _ _ _ _ _ _ Shared01.fact0 fact443 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact561 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact18 fact445 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact562 : CompletelyNormalSpace (sp6) :=
  have h1274 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1274
  have _h1273 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1274
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact0 fact451 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact563 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic13 _ _ _ _ fact556 fact562 fact561 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact564 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact6 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact565 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact14 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact19, fact21, fact23, fact25, fact6, fact26, fact27, fact29, fact32, fact34, fact43, fact46, fact48, fact49, fact57, fact58, fact61, fact66, fact65, fact67, fact68, fact72, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact6) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_false fact32) (dec_false fact34) (dec_false fact43) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact57) (dec_false fact58) (dec_false fact61) (dec_false fact66) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_true fact72) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact82, fact83⟩, realises1⟩
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact84, fact85, fact86, fact87, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact88, fact97, fact98, fact99, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact112, fact111, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact88) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨fact117, fact118⟩, realises8⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact120, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact133, fact134, fact135, fact140, fact142, fact144, fact145, fact147, fact136, fact148, fact149, fact151, fact152, fact156, fact157, fact159, fact161, fact162, fact139, fact163, fact164, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_true fact136) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact139) (dec_false fact163) (dec_true fact164) (dec_true fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact154, fact169⟩, realises16⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact170, fact171, fact172, fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact182, fact183, fact174, fact184, fact185, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact199, fact198, fact200, fact201, fact202, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact174) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact199) (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact204, fact205⟩, realises21⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact206, fact207, fact208, fact209, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact210, fact219, fact220, fact221, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact235, fact234, fact236, fact237, fact238, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact210) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact235) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact240, fact241⟩, realises31⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨fact119, fact121, fact123, fact242, fact243, fact8, fact10, fact12, fact18, fact132, fact181, fact24, fact5, fact141, fact143, fact38, fact55, fact39, fact42, fact40, fact244, fact245, fact56, fact246, fact158, fact160, fact64, fact17, fact16, fact71, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact242) (dec_false fact243) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact18) (dec_false fact132) (dec_false fact181) (dec_false fact24) (dec_false fact5) (dec_false fact141) (dec_false fact143) (dec_true fact38) (dec_true fact55) (dec_true fact39) (dec_false fact42) (dec_false fact40) (dec_false fact244) (dec_false fact245) (dec_false fact56) (dec_false fact246) (dec_false fact158) (dec_false fact160) (dec_false fact64) (dec_false fact17) (dec_false fact16) (dec_true fact71) (dec_true fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨fact36, fact51⟩, realises37⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact247, fact248, fact249, fact250, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact251, fact260, fact261, fact262, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact251) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact280, fact281⟩, realises44⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact282, fact283, fact286, fact287, fact296, fact298, fact300, fact302, fact304, fact307, fact309, fact311, fact295, fact312, fact313, fact316, fact323, fact326, fact327, fact328, fact329, fact330, fact336, fact337, fact338, fact340, fact342, fact345, fact347, fact351, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact282) (dec_false fact283) (dec_false fact286) (dec_false fact287) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact302) (dec_false fact304) (dec_false fact307) (dec_false fact309) (dec_false fact311) (dec_false fact295) (dec_false fact312) (dec_false fact313) (dec_true fact316) (dec_true fact323) (dec_true fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_true fact345) (dec_true fact347) (dec_true fact351) (dec_true fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact362, fact363⟩, realises46⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact364, fact365, fact366, fact367, fact370, fact369, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact370) (dec_false fact369) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact398, fact399⟩, realises65⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact400, fact401, fact402, fact403, fact404, fact406, fact407, fact408, fact409, fact410, fact411, fact413, fact416, fact417, fact418, fact419, fact421, fact422, fact425, fact426, fact427, fact428, fact432, fact433, fact435, fact438, fact437, fact441, fact444, fact446, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact413) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact421) (dec_false fact422) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact432) (dec_false fact433) (dec_false fact435) (dec_false fact438) (dec_false fact437) (dec_true fact441) (dec_true fact444) (dec_true fact446) (dec_true fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact454, fact455⟩, realises81⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact456, fact457, fact458, fact459, fact460, fact465, fact466, fact467, fact468, fact469, fact470, fact475, fact478, fact479, fact480, fact481, fact483, fact484, fact486, fact488, fact490, fact491, fact500, fact501, fact502, fact505, fact504, fact508, fact511, fact514, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact475) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_false fact484) (dec_false fact486) (dec_true fact488) (dec_false fact490) (dec_false fact491) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact505) (dec_false fact504) (dec_true fact508) (dec_true fact511) (dec_true fact514) (dec_true fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact526, fact529⟩, realises82⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact558, fact557, fact559, fact560, fact561, fact563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact558) (dec_false fact557) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_true fact563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact564, fact565⟩, realises83⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
