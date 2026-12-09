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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h6 : Nonempty (ℕ → ℕ) := inferInstance
  have _h7 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic73 _ _ _ Shared02.fact44 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic61 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic62 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic62 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic62 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact12 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic62 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact14 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
private theorem fact15 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
private theorem fact17 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
private theorem fact18 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic11 _ _ _ fact15 fact17 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
private theorem fact19 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact20 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic61 _ _ _ fact20 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact22 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact23 : ¬(DiscreteTopology (sp7)) :=
  propLogic61 _ _ _ fact22 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact24 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic62 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact26 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact27 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact38 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(CompactSpace (sp7)) :=
  propLogic61 _ _ _ fact28 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact31 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact32 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic61 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact33 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact34 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic61 _ _ _ fact33 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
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
  propLogic16 _ _ _ _ _ fact35 fact37 fact39 fact41 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic62 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact44 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic78 _ _ fact44 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic67 _ _ _ fact45 fact40 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact47 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h85 : Nonempty (ℕ → ℕ) := inferInstance
  have _h86 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic142 _ _ _ _ _ fact47 fact10 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact50 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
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
  propLogic127 _ _ _ _ _ _ _ _ _ _ fact50 fact51 fact44 fact55 fact56 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact59 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact60 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact59 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic70 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact62 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact63 : SecondCountableTopology (sp7) :=
  propLogic65 _ _ _ fact62 fact14 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
private theorem fact65 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic62 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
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
  propLogic62 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact69 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact65 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact70 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact71 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
private theorem fact72 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic65 _ _ _ fact70 fact71 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact73 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact58 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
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
  propLogic65 _ _ _ fact76 fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic65 _ _ _ fact81 fact36 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic65 _ _ _ fact50 fact51 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact84 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
private theorem fact85 : ¬(PreconnectedSpace (sp1)) :=
  have _h151 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h152 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact84 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact86 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h157 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h158 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact86 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact88 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
private theorem fact89 : ¬(LocallyConnectedSpace (sp1)) :=
  have _h161 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h162 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact88 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic101 _ _ _ Shared01.fact107 fact41 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact91 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h169 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h170 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact93 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h173 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h174 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h177 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h178 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h181 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h182 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact18 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact96 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic17 _ _ _ fact96 fact10 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h189 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h190 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic62 _ _ _ fact97 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact99 : ¬(DiscreteTopology (sp1)) :=
  have _h193 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic52 _ _ Shared01.fact95 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact100 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h196 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h197 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic107 _ _ _ fact24 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact101 : SigmaCompactSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact106 fact39 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact102 : RegularSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact102 fact53 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact103 : T1Space (sp1) :=
  propLogic29 _ _ _ Shared01.fact109 fact96 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact104 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h207 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h208 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic107 _ _ _ fact17 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic19 _ _ _ _ _ fact101 fact102 fact103 fact104 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp1)))
private theorem fact106 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact107 : ¬(ContractibleSpace (sp1)) :=
  propLogic62 _ _ _ fact106 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact108 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic107 _ _ _ fact108 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact110 : ¬(CompactSpace (sp1)) :=
  have _h220 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h221 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic61 _ _ _ Shared01.fact85 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact111 : ¬(LocallyCompactSpace (sp1)) :=
  have _h224 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h225 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic70 _ _ _ Shared01.fact81 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact101 fact42 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic62 _ _ _ fact40 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact114 : T2Space (sp1) :=
  propLogic29 _ _ _ Shared01.fact108 fact35 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ _ fact114 fact111 fact112 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact117 : SecondCountableTopology (sp1) :=
  propLogic29 _ _ _ Shared01.fact104 fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact118 : BaireSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared01.fact86 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact119 : TopologyByExample.KCSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CompactCubes)))
private theorem fact120 : TopologyByExample.WellFilteredSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CompactCubes)))
private theorem fact121 : BaireSpace (sp1) :=
  have _h247 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h248 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic143 _ _ _ _ _ _ _ fact118 fact55 fact120 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic131 _ _ _ _ _ _ fact101 fact117 fact114 fact121 fact111 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h254 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h255 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic107 _ _ _ fact124 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h259 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h258 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact14 fact64 h259
  exact h258
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h260 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h261 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic139 _ _ _ _ _ fact38 fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h264 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h265 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic107 _ _ _ fact64 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact129 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h268 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h269 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic107 _ _ _ fact16 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact130 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact92 fact71 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact131 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact87 fact52 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact132 : PerfectlyNormalSpace (sp1) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp1)))
private theorem fact133 : CompletelyNormalSpace (sp1) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp1)))
private theorem fact134 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic13 _ _ _ _ fact117 fact133 fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp1)))
private theorem fact135 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact88 fact36 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact136 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact105 fact51 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact137 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact138 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact139 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact140 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact141 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact142 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact143 : ¬(PreconnectedSpace (sp5)) :=
  have h297 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h297
  have _h296 : Nonempty (sp7) := inferInstance
  have h299 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h299
  have _h298 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h299
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h303 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h303
  have _h302 : Nonempty (sp7) := inferInstance
  have h305 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h305
  have _h304 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h305
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact145 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic50 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic50 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact150 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Bool)))
private theorem fact151 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic50 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Bool)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ fact19 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic50 _ _ _ fact21 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Bool)))
private theorem fact154 : ¬(DiscreteTopology (sp5)) :=
  propLogic50 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic50 _ _ _ fact25 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Bool)))
private theorem fact156 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact143 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact158 : ¬(CompactSpace (sp5)) :=
  propLogic50 _ _ _ fact29 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact159 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ fact32 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact160 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic50 _ _ _ fact34 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Bool)))
private theorem fact162 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic81 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h345 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h345
  have _h344 : Nonempty (sp7) := inferInstance
  have h347 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h347
  have _h346 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h347
    exact (inferInstance))
  propLogic82 _ _ _ fact3 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic140 _ _ _ _ _ _ _ _ _ _ fact83 Shared03.fact102 fact46 Shared03.fact69 fact57 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Bool)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact167 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Bool)))
private theorem fact168 : SecondCountableTopology (sp5) :=
  propLogic74 _ _ _ fact63 Shared03.fact101 («conditional_rule.sum-second-countable» (X := (sp7)) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic50 _ _ _ fact65 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h362 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h357 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact168 fact169 h362
  exact h357
private theorem fact171 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic50 _ _ _ fact67 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ fact68 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact173 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic74 _ _ _ fact72 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic74 _ _ _ fact80 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Bool)))
private theorem fact175 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic74 _ _ _ fact82 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Bool)))
private theorem fact176 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic74 _ _ _ fact83 Shared03.fact102 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Bool)))
private theorem fact177 : ¬(PreconnectedSpace (sp2)) :=
  have _h376 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h377 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact178 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h380 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h381 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact179 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact180 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact181 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic62 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact184 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact185 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic62 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic62 _ _ _ fact97 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact188 : ¬(DiscreteTopology (sp2)) :=
  propLogic62 _ _ _ fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact189 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic62 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact190 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact191 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact177 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact192 : ¬(CompactSpace (sp2)) :=
  propLogic61 _ _ _ Shared01.fact85 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact193 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic61 _ _ _ Shared01.fact81 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact194 : SigmaCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared01.fact106 fact39 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact195 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact196 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic144 _ _ _ Shared01.fact99 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact197 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h420 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h421 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic142 _ _ _ _ _ Shared01.fact110 fact10 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact199 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic145 _ _ _ _ _ _ _ Shared01.fact104 fact14 Shared01.fact86 Shared01.fact95 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact200 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact201 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact202 : SecondCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared01.fact104 fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact203 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic62 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h436 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h431 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact202 fact203 h436
  exact h431
private theorem fact205 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic62 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact206 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact207 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic65 _ _ _ Shared01.fact92 fact71 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact208 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic65 _ _ _ Shared01.fact112 fact79 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic65 _ _ _ Shared01.fact88 fact36 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact210 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ Shared01.fact105 fact51 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact211 : ¬(PreconnectedSpace (sp10)) :=
  have _h450 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h452 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h452
  have _h451 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h452
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h455 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h457
  have _h456 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h457
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact213 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic50 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact215 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic50 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic8 _ _ fact215 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact217 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic50 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact218 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic50 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact219 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic50 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic50 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact221 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic50 _ _ _ fact97 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact222 : ¬(DiscreteTopology (sp10)) :=
  propLogic50 _ _ _ fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic50 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact224 : ¬(ContractibleSpace (sp10)) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic8 _ _ fact211 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact226 : ¬(CompactSpace (sp10)) :=
  propLogic56 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact227 : LocallyCompactSpace (sp10) :=
  propLogic74 _ _ _ fact55 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact228 : SigmaCompactSpace (sp10) :=
  propLogic74 _ _ _ fact39 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic50 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact230 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h496 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h498 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h498
  have _h497 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h498
    exact (inferInstance))
  propLogic82 _ _ _ fact88 Shared02.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact233 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic140 _ _ _ _ _ _ _ _ _ _ fact51 Shared02.fact47 fact40 Shared02.fact33 fact56 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact235 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic53 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact236 : SecondCountableTopology (sp10) :=
  propLogic74 _ _ _ fact14 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic50 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
  have h513 : (SecondCountableTopology (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : SecondCountableTopology (sp10) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp10))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp10))
  have h508 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) fact236 fact237 h513
  exact h508
private theorem fact239 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic50 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact240 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic50 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact241 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic74 _ _ _ fact71 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact242 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic74 _ _ _ fact79 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic74 _ _ _ fact36 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact244 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic74 _ _ _ fact51 Shared02.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact245 : ¬(PreconnectedSpace (sp8)) :=
  have _h527 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h529 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h529
  have _h528 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h529
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact246 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h532 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h534 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h534
  have _h533 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h534
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact247 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact249 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic61 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic8 _ _ fact249 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact252 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic61 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ fact18 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic61 _ _ _ fact97 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact256 : ¬(DiscreteTopology (sp8)) :=
  propLogic61 _ _ _ fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic61 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact258 : ¬(ContractibleSpace (sp8)) :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact259 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic8 _ _ fact245 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact260 : CompactSpace (sp8) :=
  propLogic65 _ _ _ fact38 Shared03.fact73 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact261 : LocallyCompactSpace (sp8) :=
  propLogic65 _ _ _ fact55 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact262 : SigmaCompactSpace (sp8) :=
  propLogic65 _ _ _ fact39 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic61 _ _ _ fact42 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact264 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h573 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h575 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h575
  have _h574 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h575
    exact (inferInstance))
  propLogic99 _ _ _ fact88 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic111 _ _ _ _ _ _ _ _ _ _ fact51 Shared03.fact102 fact40 Shared03.fact69 fact56 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact269 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic70 _ _ _ fact124 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact270 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic113 _ _ _ _ _ fact38 Shared03.fact73 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic61 _ _ _ fact64 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic61 _ _ _ fact17 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact273 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic61 _ _ _ fact16 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact274 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic65 _ _ _ fact71 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact275 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic65 _ _ _ fact79 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact276 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic65 _ _ _ fact36 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact277 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic65 _ _ _ fact51 Shared03.fact102 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact278 : ¬(PreconnectedSpace (sp3)) :=
  have _h602 : Nonempty (ℕ → Bool) := inferInstance
  have _h603 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact279 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h606 : Nonempty (ℕ → Bool) := inferInstance
  have _h607 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact280 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact281 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic61 _ _ _ fact280 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact282 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact283 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact282 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact284 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact285 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic65 _ _ _ fact284 Shared03.fact31 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact286 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact30 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact287 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact33 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact289 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact290 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ fact289 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact291 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact292 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ fact291 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact293 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact98 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact294 : TopologyByExample.PunctiformSpace (sp3) :=
  propLogic65 _ _ _ fact293 Shared03.fact26 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact295 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact296 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact297 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared03.fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact298 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic65 _ _ _ fact296 fact297 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact299 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact300 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact278 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact301 : ¬(CompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact302 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact303 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared03.fact2 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact304 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact306 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact307 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact308 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact309 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact304 fact306 fact307 fact308 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic61 _ _ _ fact309 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact311 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact311 fact291 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact313 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic67 _ _ _ fact312 Shared03.fact20 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact314 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact315 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h676 : Nonempty (ℕ → Bool) := inferInstance
  have _h677 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic142 _ _ _ _ _ fact314 Shared03.fact30 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact316 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact315 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact317 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact318 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact319 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact320 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact318 fact319 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact321 : BaireSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ Shared03.fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic23 _ _ _ _ _ Shared03.fact5 Shared03.fact13 fact321 Shared03.fact21 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact323 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic146 _ _ _ _ _ _ _ _ _ _ fact317 Shared03.fact29 fact320 Shared03.fact27 fact322 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact324 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact316 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact325 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact326 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact327 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact325 fact305 fact326 fact291 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic70 _ _ _ fact327 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact329 : SecondCountableTopology (sp3) :=
  propLogic65 _ _ _ fact326 Shared03.fact13 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact330 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic62 _ _ _ Shared03.fact16 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h710 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h705 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact329 fact330 h710
  exact h705
private theorem fact332 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact333 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity := TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
private theorem fact334 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic65 _ _ _ fact332 fact333 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact335 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact337 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact335 fact336 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact338 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact339 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic5 _ _ _ _ fact336 Shared03.fact13 Shared03.fact7 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact340 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact338 fact339 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact341 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h730 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h729 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact341 h730
    exact h729
private theorem fact343 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact326 fact342 fact338 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact344 : PerfectlyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact345 : CompletelyNormalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact346 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic13 _ _ _ _ Shared03.fact13 fact345 fact339 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact347 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact343 fact346 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic65 _ _ _ fact305 Shared03.fact4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact349 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic65 _ _ _ fact317 Shared03.fact29 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact350 : ¬(PreconnectedSpace (sp6)) :=
  have h745 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h745
  have _h744 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h745
    exact (inferInstance))
  have _h746 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic61 _ _ _ Shared02.fact44 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h750 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h750
  have _h749 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h750
    exact (inferInstance))
  have _h751 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact11 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact352 : ¬(LocallyConnectedSpace (sp6)) :=
  have h755 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h755
  have _h754 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h755
    exact (inferInstance))
  have _h756 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact25 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact353 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic101 _ _ _ Shared02.fact43 Shared03.fact19 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact354 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact353 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact355 : TopologyByExample.TotallyPathDisconnectedSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact76 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact356 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h766 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h766
  have _h765 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h766
    exact (inferInstance))
  have _h767 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact30 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact357 : ¬(TotallySeparatedSpace (sp6)) :=
  have h771 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h771
  have _h770 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h771
    exact (inferInstance))
  have _h772 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact32 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h776 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h776
  have _h775 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h776
    exact (inferInstance))
  have _h777 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact33 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact359 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h781 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h781
  have _h780 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h781
    exact (inferInstance))
  have _h782 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact14 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact360 : ¬(DiscreteTopology (sp6)) :=
  have h786 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h786
  have _h785 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h786
    exact (inferInstance))
  propLogic52 _ _ Shared03.fact15 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact361 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact69 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact362 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have h792 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h792
  have _h791 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h792
    exact (inferInstance))
  have _h793 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact40 Shared02.fact68 fact297 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact363 : ¬(ContractibleSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact364 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic70 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact365 : ¬(CompactSpace (sp6)) :=
  have h801 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h801
  have _h800 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h801
    exact (inferInstance))
  have _h802 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact3 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact366 : ¬(LocallyCompactSpace (sp6)) :=
  have h806 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h806
  have _h805 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h806
    exact (inferInstance))
  have _h807 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic107 _ _ _ Shared03.fact24 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact367 : ¬(SigmaCompactSpace (sp6)) :=
  have h811 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h811
  have _h810 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h811
    exact (inferInstance))
  have _h812 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic62 _ _ _ Shared03.fact2 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact368 : TopologyByExample.NowhereLocallyCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact27 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact369 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic62 _ _ _ Shared03.fact20 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact370 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h820 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h820
  have _h819 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h820
    exact (inferInstance))
  have _h821 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 Shared03.fact5 Shared03.fact21 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact371 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact372 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h827 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h827
  have _h826 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h827
    exact (inferInstance))
  have _h828 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 Shared02.fact47 Shared03.fact5 Shared03.fact13 Shared03.fact21 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact373 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact374 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h834 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h834
  have _h833 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h834
    exact (inferInstance))
  have _h835 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic107 _ _ _ Shared03.fact28 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact375 : SecondCountableTopology (sp6) :=
  propLogic29 _ _ _ Shared02.fact72 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact376 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h842 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h842
  have _h841 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h842
    exact (inferInstance))
  have _h843 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  propLogic107 _ _ _ Shared03.fact16 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h845 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h837 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact375 fact376 h845
  exact h837
private theorem fact378 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic148 _ _ _ _ _ _ _ _ Shared02.fact33 fact333 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact379 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic149 _ _ _ _ _ _ _ _ Shared02.fact33 fact336 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact380 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact51 fact339 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact381 : CompletelyNormalSpace (sp6) :=
  have h855 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h855
  have _h854 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h855
    exact (inferInstance))
  propLogic72 _ _ _ Shared02.fact33 fact345 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact382 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic13 _ _ _ _ fact375 fact381 fact380 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact383 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact39 Shared03.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact384 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact47 Shared03.fact29 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact385 : ¬(PreconnectedSpace (sp0)) :=
  have _h863 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h866 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h866
  have h865 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h866
    exact (inferInstance))
  let : Nonempty ℕ := h865
  have _h864 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact386 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h869 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h872 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h872
  have h871 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h872
    exact (inferInstance))
  let : Nonempty ℕ := h871
  have _h870 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact387 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact25 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact388 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic7 _ _ fact385 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact389 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact390 : Countable (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact40 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact391 : T1Space (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact75 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact392 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact393 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact392 Shared02.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact394 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic120 _ _ _ Shared03.fact31 fact393 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact395 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact30 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact396 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact33 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact398 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact14 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact399 : ¬(DiscreteTopology (sp0)) :=
  propLogic121 _ _ _ Shared03.fact15 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact400 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact401 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact400 fact391 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact402 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
private theorem fact403 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact402 Shared02.fact69 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact404 : TopologyByExample.PunctiformSpace (sp0) :=
  propLogic120 _ _ _ Shared03.fact26 fact403 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact405 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic150 _ _ _ _ _ _ _ _ Shared02.fact55 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact406 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact405 Shared02.fact55 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact407 : TopologyByExample.HasCountableDispersionSet (sp0) :=
  propLogic120 _ _ _ fact297 fact406 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact408 : ¬(ContractibleSpace (sp0)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact409 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic8 _ _ fact385 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact410 : ¬(CompactSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact411 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact412 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic121 _ _ _ Shared03.fact2 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact413 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact414 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic123 _ _ _ fact413 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact415 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact416 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic124 _ _ _ fact415 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact417 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact401 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact418 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h937 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  have h940 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h940
  have h939 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h940
    exact (inferInstance))
  let : Nonempty ℕ := h939
  have _h938 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  propLogic110 _ _ _ _ _ Shared03.fact30 fact417 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact419 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact418 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h949 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h948 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic151 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact40 Shared02.fact33 h949
    exact h948
private theorem fact421 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic126 _ _ Shared02.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h952 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h947 : FirstCountableTopology (OnePoint (ℕ)) := propLogic36 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact420 fact421 h952
    exact h947
private theorem fact423 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact390 fact422 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact424 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact423 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact425 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact400 Shared02.fact56 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact426 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic103 _ _ Shared02.fact38 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact427 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic50 _ _ _ fact426 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact428 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic152 _ _ _ _ _ _ _ Shared03.fact13 fact424 fact425 fact427 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact429 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact419 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact430 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic153 _ _ _ Shared03.fact28 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact431 : SecondCountableTopology (sp0) :=
  propLogic120 _ _ _ Shared03.fact13 fact424 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact432 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic121 _ _ _ Shared03.fact16 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h971 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h966 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact431 fact432 h971
  exact h966
private theorem fact434 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic154 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact52 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
private theorem fact435 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact434 Shared02.fact52 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact436 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic120 _ _ _ fact333 fact435 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact437 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic154 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact53 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem fact438 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact437 Shared02.fact53 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact439 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic120 _ _ _ fact336 fact438 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact440 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic155 _ _ Shared02.fact51 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem fact441 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact440 Shared02.fact51 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact442 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic120 _ _ _ fact339 fact441 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact443 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic156 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact77 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
private theorem fact444 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact443 Shared02.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact445 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic120 _ _ _ fact346 fact444 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact446 : CompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact447 : T2Space (OnePoint (ℕ)) :=
  propLogic158 _ _ _ Shared02.fact74 Shared02.fact78 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact448 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic159 _ _ _ _ Shared02.fact74 Shared02.fact78 Shared02.fact59 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact449 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic160 _ _ _ _ _ fact446 fact447 fact448 fact400 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact450 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ fact449 fact421 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact451 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact452 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact450 fact451 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact453 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact452 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact454 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic120 _ _ _ Shared03.fact4 fact453 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact455 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic126 _ _ Shared02.fact47 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact456 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact455 Shared02.fact47 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem fact457 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic120 _ _ _ Shared03.fact29 fact456 («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact458 : ¬(PreconnectedSpace (sp4)) :=
  have h1022 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1022
  have h1023 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h1023
  have _h1021 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h1025 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1025
  have _h1024 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1025
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact459 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h1029 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1029
  have h1030 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h1030
  have _h1028 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h1032 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1032
  have _h1031 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1032
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact460 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1036 : Nonempty (ℕ → Bool) := inferInstance
  have _h1037 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic61 _ _ _ fact280 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact461 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact460 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact462 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact463 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact464 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1047 : Nonempty (ℕ → Bool) := inferInstance
  have _h1048 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ _ _ fact306 fact463 fact312 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact465 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic50 _ _ _ fact464 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact466 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact465 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact467 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1054 : Nonempty (ℕ → Bool) := inferInstance
  have _h1055 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact468 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact467 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact469 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1060 : Nonempty (ℕ → Bool) := inferInstance
  have _h1061 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact470 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic50 _ _ _ fact469 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact471 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1066 : Nonempty (ℕ → Bool) := inferInstance
  have _h1067 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact472 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic50 _ _ _ fact471 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact473 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1072 : Nonempty (ℕ → Bool) := inferInstance
  have _h1073 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic62 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic50 _ _ _ fact473 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact475 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1078 : Nonempty (ℕ → Bool) := inferInstance
  have _h1079 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic61 _ _ _ fact289 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact476 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic50 _ _ _ fact475 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact477 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1084 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ fact291 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact478 : ¬(DiscreteTopology (sp4)) :=
  propLogic50 _ _ _ fact477 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact479 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1089 : Nonempty (ℕ → Bool) := inferInstance
  have _h1090 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic107 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact480 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic50 _ _ _ fact479 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact481 : ¬(ContractibleSpace (sp4)) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact482 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic8 _ _ fact458 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact483 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact484 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact483 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact485 : CompactSpace (sp4) :=
  propLogic74 _ _ _ fact484 Shared03.fact73 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact486 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact320 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact487 : LocallyCompactSpace (sp4) :=
  propLogic74 _ _ _ fact486 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact488 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact307 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact489 : SigmaCompactSpace (sp4) :=
  propLogic74 _ _ _ fact488 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact490 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic56 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact491 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic81 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact492 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h1117 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1117
  have h1118 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h1118
  have _h1116 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have h1120 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1120
  have _h1119 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1120
    exact (inferInstance))
  propLogic82 _ _ _ fact460 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact493 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact492 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact494 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact317 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact495 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic61 _ _ _ fact312 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact496 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1130 : Nonempty (ℕ → Bool) := inferInstance
  have _h1131 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ _ fact314 fact317 Shared01.fact11 Shared01.fact14 Shared01.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact497 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic140 _ _ _ _ _ _ _ _ _ _ fact494 Shared03.fact102 fact495 Shared03.fact69 fact496 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact498 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact493 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact499 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact500 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h1140 : Nonempty (ℕ → Bool) := inferInstance
  have _h1141 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic139 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact501 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic112 _ _ _ _ _ fact484 Shared03.fact73 fact500 («conditional_rule.sum-linearly-orderable-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact502 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h1146 : Nonempty (ℕ → Bool) := inferInstance
  have _h1147 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic107 _ _ _ Shared01.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact503 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic50 _ _ _ fact502 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact504 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic135 _ _ _ _ _ _ _ _ fact483 fact325 Shared01.fact1 Shared01.fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact505 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic74 _ _ _ fact504 Shared03.fact85 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact506 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic136 _ _ _ _ _ _ _ _ fact483 fact325 Shared01.fact1 Shared01.fact22 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact507 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic74 _ _ _ fact506 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact508 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact338 Shared01.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact509 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic74 _ _ _ fact508 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact510 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact326 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact511 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact74 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact512 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact513 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic137 _ _ _ _ _ _ _ _ fact483 fact304 fact512 Shared01.fact1 Shared01.fact18 Shared01.fact8 fact326 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact514 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact513 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact515 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic13 _ _ _ _ fact510 fact514 fact508 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact516 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic74 _ _ _ fact515 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact517 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic29 _ _ _ fact305 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact518 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic74 _ _ _ fact517 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact519 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic74 _ _ _ fact494 Shared03.fact102 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (Bool)))
private theorem fact520 : ¬(PreconnectedSpace (sp9)) :=
  have _h1183 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h1185 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1185
  have _h1184 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1185
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact521 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h1188 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h1190 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1190
  have _h1189 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1190
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact522 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact523 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic7 _ _ fact520 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact524 : T1Space (sp9) :=
  propLogic65 _ _ _ Shared01.fact19 Shared03.fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact525 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact526 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic20 _ _ _ fact524 fact525 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact527 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact528 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact530 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact531 : ¬(DiscreteTopology (sp9)) :=
  propLogic61 _ _ _ Shared01.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact532 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact533 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic65 _ _ _ Shared01.fact20 Shared03.fact88 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact534 : ¬(ContractibleSpace (sp9)) :=
  propLogic7 _ _ fact521 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact535 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic8 _ _ fact520 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact536 : CompactSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact1 Shared03.fact73 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact537 : LocallyCompactSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact33 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact538 : SigmaCompactSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact17 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact539 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic61 _ _ _ Shared01.fact34 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact540 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact541 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h1231 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h1233 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1233
  have _h1232 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1233
    exact (inferInstance))
  propLogic99 _ _ _ Shared01.fact24 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact542 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact541 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact543 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic111 _ _ _ _ _ _ _ _ _ _ Shared01.fact40 Shared03.fact102 Shared01.fact28 Shared03.fact69 Shared01.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact544 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic7 _ _ fact542 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact545 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic70 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact546 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic113 _ _ _ _ _ Shared01.fact1 Shared03.fact73 Shared01.fact32 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact547 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic61 _ _ _ Shared01.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact548 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact21 Shared03.fact85 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact549 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact22 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact550 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact23 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact551 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact43 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact552 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact7 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact553 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic65 _ _ _ Shared01.fact40 Shared03.fact102 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact19, fact21, fact23, fact25, fact6, fact26, fact27, fact29, fact32, fact34, fact43, fact46, fact48, fact49, fact57, fact58, fact61, fact66, fact65, fact67, fact68, fact72, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact6) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_false fact32) (dec_false fact34) (dec_false fact43) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact57) (dec_false fact58) (dec_false fact61) (dec_false fact66) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_true fact72) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact82, fact83⟩, realises57⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact85, fact87, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact98, fact99, fact100, fact105, fact107, fact109, fact110, fact111, fact101, fact112, fact113, fact115, fact116, fact122, fact123, fact125, fact127, fact128, fact104, fact129, fact130, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_true fact101) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact104) (dec_false fact129) (dec_true fact130) (dec_true fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact135, fact136⟩, realises59⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨fact84, fact86, fact88, fact137, fact138, fact8, fact10, fact12, fact18, fact97, fact139, fact24, fact5, fact106, fact108, fact38, fact55, fact39, fact42, fact40, fact140, fact141, fact56, fact142, fact124, fact126, fact64, fact17, fact16, fact71, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact137) (dec_false fact138) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact18) (dec_false fact97) (dec_false fact139) (dec_false fact24) (dec_false fact5) (dec_false fact106) (dec_false fact108) (dec_true fact38) (dec_true fact55) (dec_true fact39) (dec_false fact42) (dec_false fact40) (dec_false fact140) (dec_false fact141) (dec_false fact56) (dec_false fact142) (dec_false fact124) (dec_false fact126) (dec_false fact64) (dec_false fact17) (dec_false fact16) (dec_true fact71) (dec_true fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨fact36, fact51⟩, realises62⟩
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact143, fact144, fact145, fact146, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact147, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact170, fact169, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact147) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact170) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨fact175, fact176⟩, realises63⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact177, fact178, fact179, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact181, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact204, fact203, fact205, fact206, fact207, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact181) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact204) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact209, fact210⟩, realises65⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact211, fact212, fact213, fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact215, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact238, fact237, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact215) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact238) (dec_false fact237) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact243, fact244⟩, realises67⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact245, fact246, fact247, fact248, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact249, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact249) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact276, fact277⟩, realises69⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact278, fact279, fact281, fact282, fact283, fact285, fact286, fact287, fact288, fact290, fact292, fact294, fact298, fact299, fact300, fact301, fact302, fact303, fact310, fact313, fact315, fact316, fact323, fact324, fact328, fact331, fact330, fact334, fact337, fact340, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact278) (dec_false fact279) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_true fact294) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact310) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact323) (dec_false fact324) (dec_false fact328) (dec_false fact331) (dec_false fact330) (dec_true fact334) (dec_true fact337) (dec_true fact340) (dec_true fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact348, fact349⟩, realises105⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact377, fact376, fact378, fact379, fact380, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact377) (dec_false fact376) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_true fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨fact383, fact384⟩, realises125⟩
-- 0000010000011000000100000001111: sum(complete-erdos-dispersion-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact385, fact386, fact387, fact388, fact389, fact394, fact395, fact396, fact397, fact398, fact399, fact404, fact407, fact408, fact409, fact410, fact411, fact412, fact414, fact416, fact418, fact419, fact428, fact429, fact430, fact433, fact432, fact436, fact439, fact442, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  Core.mk_realises 2013796384 (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact404) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_true fact416) (dec_false fact418) (dec_false fact419) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact433) (dec_false fact432) (dec_true fact436) (dec_true fact439) (dec_true fact442) (dec_true fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact454, fact457⟩, realises129⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact458, fact459, fact461, fact462, fact466, fact468, fact470, fact472, fact474, fact476, fact478, fact480, fact465, fact481, fact482, fact485, fact487, fact489, fact490, fact491, fact492, fact493, fact497, fact498, fact499, fact501, fact503, fact505, fact507, fact509, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact458) (dec_false fact459) (dec_false fact461) (dec_false fact462) (dec_false fact466) (dec_false fact468) (dec_false fact470) (dec_false fact472) (dec_false fact474) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact465) (dec_false fact481) (dec_false fact482) (dec_true fact485) (dec_true fact487) (dec_true fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_true fact507) (dec_true fact509) (dec_true fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact518, fact519⟩, realises138⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact520, fact521, fact522, fact523, fact526, fact525, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact526) (dec_false fact525) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true fact537) (dec_true fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_true fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact552, fact553⟩, realises140⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
