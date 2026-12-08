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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealExtensions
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp1 := (Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev sp2 := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h7 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
private theorem fact3 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
private theorem fact4 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact3 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact5 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic36 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact6 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic43 _ _ _ fact5 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact8 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
private theorem fact9 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact10 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact11 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact12 : T1Space (sp1) :=
  propLogic64 _ _ _ Shared00.fact16 fact11 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact14 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic23 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact15 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact19 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact21 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
private theorem fact22 : TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension :=
  propLogic75 _ _ _ _ fact2 fact21 fact11 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact23 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact24 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic64 _ _ _ Shared00.fact17 fact23 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact25 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact26 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact27 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
private theorem fact28 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact27 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact29 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ fact28 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact30 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact31 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic22 _ _ _ fact30 fact27 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact32 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact31 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact33 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact32 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact34 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact27 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact35 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact36 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
private theorem fact37 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic68 _ _ _ fact36 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact38 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact39 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic26 _ _ _ fact2 fact38 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact40 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h76 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h77 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 fact40 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact42 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact43 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h84 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h85 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  propLogic135 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact40 fact43 Shared00.fact10 fact40 fact44 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact42 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic86 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact48 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ Shared00.fact22 fact21 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact49 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h96 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h91 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact48 fact49 h96
  exact h91
private theorem fact51 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ _ fact30 fact2 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact52 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact18 fact51 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact53 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact54 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact19 fact53 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact55 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact56 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact23 fact55 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact57 : PerfectlyNormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact58 : CompletelyNormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact59 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic12 _ _ _ _ fact21 fact58 fact55 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact60 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact44 fact59 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact61 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact6 fact8 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact62 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact40 fact43 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact63 : ¬(IndiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact64 : ¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic37 _ _ _ fact2 fact63 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact65 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact66 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact64 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact67 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact68 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic23 _ _ _ fact21 fact27 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact70 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact71 : TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact72 : ¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact65 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact73 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension) :=
  propLogic24 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact78 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h148 : (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) → (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) → (T1Space TopologyByExample.DiscreteRationalExtension) → (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DiscreteRationalExtension
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := h1
      let : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := h2
      let : T1Space TopologyByExample.DiscreteRationalExtension := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder)
    have h147 : ∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder := propLogic75 (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) (SecondCountableTopology TopologyByExample.DiscreteRationalExtension) (T1Space TopologyByExample.DiscreteRationalExtension) (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) fact2 fact21 fact11 h148
    exact h147
private theorem fact80 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h150 : Nonempty (ℕ → Bool) := inferInstance
  have h152 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h152
  have _h151 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h152
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h155 : Nonempty (ℕ → Bool) := inferInstance
  have h157 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h157
  have _h156 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h157
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact82 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact83 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact84 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic24 _ _ fact80 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact85 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact86 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact78 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact87 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact86 Shared01.fact43 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact88 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact89 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact88 Shared01.fact36 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact90 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact80 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact91 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact90 Shared01.fact35 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact92 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact93 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact92 Shared01.fact33 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact94 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact96 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact97 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact96 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact98 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact69 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact99 : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact98 Shared01.fact37 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact100 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact101 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact102 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact101 Shared01.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact103 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic24 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact104 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact105 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact106 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact107 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact106 Shared01.fact27 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact108 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact109 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact108 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact110 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact107 fact109 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact111 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact112 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact111 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact113 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact115 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact116 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact117 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact113 fact115 fact111 fact116 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact118 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact117 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact119 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic80 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h232 : Nonempty (ℕ → Bool) := inferInstance
  have h234 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h234
  have _h233 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h234
    exact (inferInstance))
  propLogic81 _ _ _ fact82 Shared01.fact30 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic24 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact122 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact123 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact124 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact125 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact126 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact125 fact96 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact127 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h250 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact122 fact92 fact123 fact124 fact126 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact128 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic14 _ _ _ fact127 Shared01.fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic24 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact130 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact122 fact92 fact123 fact124 fact126 fact96 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact131 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic82 _ _ _ fact130 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact132 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact123 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact133 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact124 Shared01.fact42 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h264 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h259 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic75 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact93 fact132 fact133 h264
    exact h259
private theorem fact135 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact100 Shared01.fact16 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact136 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact137 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact136 Shared01.fact18 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact138 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact139 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact138 Shared01.fact19 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact140 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact141 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact140 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact142 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h282 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h281 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact142 h282
    exact h281
private theorem fact144 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact123 fact143 fact140 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact145 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact144 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact146 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact114 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact147 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact148 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic79 _ _ _ fact147 Shared01.fact13 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact149 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact22 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact150 : T1Space (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact42 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact151 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact149 fact150 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact152 : TotallyDisconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact36 fact151 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact153 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic118 _ _ Shared01.fact4 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact154 : ¬(DiscreteTopology ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic48 _ _ _ fact153 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact155 : ¬(PreconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic37 _ _ _ fact152 fact154 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact156 : TopologyByExample.ScatteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact22 fact149 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic7 _ _ Shared01.fact10 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
private theorem fact158 : ¬(TopologyByExample.StronglyConnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic82 _ _ _ fact157 («conditional_rule.sum-strongly-connected-summands» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact159 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic28 _ _ _ fact156 fact158 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact160 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact161 : ¬(LocallyConnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic48 _ _ _ fact160 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic28 _ _ _ fact156 fact158 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact163 : CompactSpace (OnePoint (ℕ)) :=
  propLogic120 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact164 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact165 : ParacompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact32 fact164 («conditional_rule.sum-paracompact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact166 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic55 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact167 : ¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic129 _ _ _ _ fact165 fact156 fact166 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact168 : Countable (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact6 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact169 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact168 fact150 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact170 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact43 fact169 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact171 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ _ Shared01.fact33 Shared01.fact28 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact172 : T0Space (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact34 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact173 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic26 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
private theorem fact174 : TotallySeparatedSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact35 fact173 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact175 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact33 fact171 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact176 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.PunctiformSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact37 fact176 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact178 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic124 _ _ _ _ _ _ _ _ Shared01.fact21 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact179 : TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact21 fact178 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(ContractibleSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic24 _ _ fact159 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact181 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic130 _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact6 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact182 : TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact16 fact181 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact183 : ¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic11 _ _ _ fact182 fact166 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact184 : RegularSpace (OnePoint (ℕ)) :=
  propLogic125 _ _ _ _ Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact185 : RegularSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact27 fact184 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact186 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact187 : WeaklyLocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact28 fact186 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact188 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic1 _ _ _ fact185 fact187 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact189 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact190 : SigmaCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact40 fact189 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic55 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact192 : TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic116 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic136 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23 fact153 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact194 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic24 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h388 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h387 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic127 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact6 Shared01.fact2 h388
    exact h387
private theorem fact196 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ Shared01.fact14 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h391 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h386 : FirstCountableTopology (OnePoint (ℕ)) := propLogic26 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact195 fact196 h391
    exact h386
private theorem fact198 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact168 fact197 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact199 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact39 fact198 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact200 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic128 _ _ _ _ fact199 fact156 fact154 (fun _ _ _ ↦ «conditional_rule.scattered-second-countable-cdh-implies-discrete» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic24 _ _ fact194 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ) ⊕ (OnePoint (ℕ)))))
private theorem fact202 : ¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic82 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact203 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact42 fact150 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h402 : (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) → (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) → (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) → (∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ) ⊕ (OnePoint (ℕ))
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) := h1
      let : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) := h2
      let : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder)
    have h399 : ∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder := propLogic75 (∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder) (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) fact175 fact199 fact203 h402
    exact h399
private theorem fact205 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (OnePoint (ℕ))))
private theorem fact206 : TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact18 fact205 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact207 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (OnePoint (ℕ))))
private theorem fact208 : TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact19 fact207 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact209 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ _ _ _ _ _ _ Shared01.fact17 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact210 : TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact17 fact209 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact211 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic132 _ _ _ _ Shared01.fact8 Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact212 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic12 _ _ _ _ fact198 fact211 fact209 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (OnePoint (ℕ))))
private theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact44 fact212 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact214 : T2Space (OnePoint (ℕ)) :=
  propLogic121 _ _ _ Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact215 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic133 _ _ _ _ Shared01.fact41 Shared01.fact28 Shared01.fact25 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact216 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic134 _ _ _ _ _ fact163 fact214 fact215 fact149 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact217 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic20 _ _ _ fact216 fact196 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact217 fact186 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact5 fact218 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact220 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact13 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact221 : TopologicalSpace.SeparableSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic79 _ _ _ Shared01.fact13 fact220 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact222 : ¬(PreconnectedSpace (sp0)) :=
  have _h438 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h439 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact223 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h442 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h443 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact224 : LocallyConnectedSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact62 Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact225 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact222 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact226 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ Shared01.fact57 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact227 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact229 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact73 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact77 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact74 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact233 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ Shared01.fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact69 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact235 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact223 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact236 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact237 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact238 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact239 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact238 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact240 : SigmaCompactSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact66 Shared02.fact92 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact241 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact68 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic58 _ _ _ Shared01.fact58 Shared02.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h484 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have _h485 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic137 _ _ _ _ _ Shared01.fact61 Shared02.fact95 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact245 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ Shared01.fact59 Shared02.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact246 : T2Space (sp0) :=
  propLogic64 _ _ _ Shared01.fact64 Shared02.fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact247 : BaireSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact46 Shared02.fact76 («conditional_rule.sum-baire» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact248 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact240 fact245 fact246 fact247 fact239 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact250 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic86 _ _ _ Shared01.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ Shared01.fact56 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h504 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h501 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact245 fact251 h504
  exact h501
private theorem fact253 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact54 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ Shared01.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact255 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact52 Shared02.fact85 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact256 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact78 Shared02.fact102 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact45 Shared02.fact75 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact75 Shared02.fact99 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact259 : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact260 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact261 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic24 _ _ fact259 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact262 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact263 : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogic24 _ _ fact260 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact264 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact265 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogic24 _ _ fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogic24 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := by
  have h532 : (SecondCountableTopology TopologyByExample.DisjointCubes) → (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := by
    clear * - 
    let X : Type _ := TopologyByExample.DisjointCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.DisjointCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
  have h531 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) Shared01.fact59 Shared01.fact56 h532
  exact h531
private theorem fact269 : ¬(PreconnectedSpace (sp2)) :=
  have _h534 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have h536 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h536
  have _h535 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h536
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h539 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have h541 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h541
  have _h540 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h541
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact271 : LocallyConnectedSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact62 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact269 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact273 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic55 _ _ _ Shared01.fact57 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact76 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact276 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact73 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact277 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact77 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact79 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact74 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact280 : ¬(DiscreteTopology (sp2)) :=
  propLogic55 _ _ _ Shared01.fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact281 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact69 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact282 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact283 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact284 : ¬(CompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact285 : RegularSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact70 Shared03.fact70 («conditional_rule.sum-regular» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact286 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact65 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact287 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact288 : SigmaCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact66 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact68 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact290 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h584 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  have h586 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h586
  have _h585 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h586
    exact (inferInstance))
  propLogic105 _ _ _ _ _ Shared01.fact73 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared01.fact75 Shared03.fact73 Shared01.fact58 Shared03.fact44 Shared01.fact51 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact296 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared01.fact59 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic55 _ _ _ Shared01.fact56 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h601 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h596 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact296 fact297 h601
  exact h596
private theorem fact299 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact54 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic55 _ _ _ Shared01.fact53 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact301 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact52 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact78 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact45 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared01.fact75 Shared03.fact73 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
-- 0000000000001000000100000001111: sum(circle, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨fact0, fact1, fact6, fact7, fact14, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact24, fact25, fact26, fact29, fact33, fact34, fact35, fact37, fact41, fact42, fact45, fact46, fact47, fact50, fact49, fact52, fact54, fact56, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  Core.mk_realises 2013794304 (dec_false fact0) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact14) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact41) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact49) (dec_true fact52) (dec_true fact54) (dec_true fact56) (dec_true fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨fact61, fact62⟩, realises36⟩
-- 0000011110011000000100000111111: discrete-rational-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(PreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension) ∧ (TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension) ∧ (ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension) ∧ (¬(ContractibleSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DiscreteRationalExtension)) ∧ (¬(CompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteRationalExtension)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension)) ∧ (∃ o : LinearOrder TopologyByExample.DiscreteRationalExtension, @OrderTopology TopologyByExample.DiscreteRationalExtension _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension) := ⟨fact64, fact65, fact5, fact66, fact67, fact68, fact40, fact39, fact2, fact69, fact70, fact71, fact23, fact72, fact73, fact28, fact3, fact27, fact74, fact36, fact75, fact76, fact44, fact77, fact78, fact79, fact22, fact51, fact53, fact55, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.DiscreteRationalExtension) = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  Core.mk_realises 2114460128 (dec_false fact64) (dec_false fact65) (dec_false fact5) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact40) (dec_true fact39) (dec_true fact2) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact23) (dec_false fact72) (dec_false fact73) (dec_false fact28) (dec_false fact3) (dec_false fact27) (dec_false fact74) (dec_true fact36) (dec_false fact75) (dec_false fact76) (dec_false fact44) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact22) (dec_true fact51) (dec_true fact53) (dec_true fact55) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114460128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DiscreteRationalExtension), inferInstance, ⟨fact8, fact43⟩, realises49⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨fact80, fact81, fact83, fact84, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact102, fact103, fact104, fact105, fact110, fact112, fact118, fact119, fact120, fact121, fact128, fact129, fact131, fact134, fact135, fact137, fact139, fact141, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact87) (dec_true fact89) (dec_true fact91) (dec_true fact93) (dec_false fact95) (dec_false fact97) (dec_true fact99) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_true fact110) (dec_true fact112) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_true fact128) (dec_false fact129) (dec_false fact131) (dec_true fact134) (dec_true fact135) (dec_true fact137) (dec_true fact139) (dec_true fact141) (dec_true fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨fact146, fact148⟩, realises55⟩
-- 0000011111011000110100000111111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.ScatteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact155, fact159, fact161, fact162, fact167, fact170, fact152, fact174, fact175, fact156, fact154, fact177, fact179, fact180, fact183, fact166, fact188, fact190, fact191, fact192, fact193, fact194, fact200, fact201, fact202, fact204, fact182, fact206, fact208, fact210, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact155) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact167) (dec_true fact170) (dec_true fact152) (dec_true fact174) (dec_true fact175) (dec_true fact156) (dec_false fact154) (dec_true fact177) (dec_true fact179) (dec_false fact180) (dec_false fact183) (dec_false fact166) (dec_true fact188) (dec_true fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact204) (dec_true fact182) (dec_true fact206) (dec_true fact208) (dec_true fact210) (dec_true fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, ⟨fact219, fact221⟩, realises59⟩
-- 0010000000000000010000000000011: sum(disjoint-cubes, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨fact222, fact223, fact224, fact225, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact226, fact235, fact236, fact237, fact239, fact240, fact241, fact242, fact243, fact244, fact248, fact249, fact250, fact252, fact251, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  Core.mk_realises 1610743812 (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact226) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact252) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact257, fact258⟩, realises68⟩
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨fact259, fact260, Shared01.fact62, fact261, fact262, Shared01.fact76, Shared01.fact73, Shared01.fact77, Shared01.fact79, Shared01.fact74, Shared01.fact55, Shared01.fact69, Shared01.fact57, fact263, fact264, Shared01.fact47, Shared01.fact61, Shared01.fact66, Shared01.fact68, Shared01.fact58, fact265, fact266, Shared01.fact51, fact267, Shared01.fact71, fact268, Shared01.fact56, Shared01.fact54, Shared01.fact53, Shared01.fact52, Shared01.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false fact259) (dec_false fact260) (dec_true Shared01.fact62) (dec_false fact261) (dec_false fact262) (dec_false Shared01.fact76) (dec_false Shared01.fact73) (dec_false Shared01.fact77) (dec_false Shared01.fact79) (dec_false Shared01.fact74) (dec_false Shared01.fact55) (dec_false Shared01.fact69) (dec_false Shared01.fact57) (dec_false fact263) (dec_false fact264) (dec_false Shared01.fact47) (dec_true Shared01.fact61) (dec_true Shared01.fact66) (dec_false Shared01.fact68) (dec_false Shared01.fact58) (dec_false fact265) (dec_false fact266) (dec_false Shared01.fact51) (dec_false fact267) (dec_false Shared01.fact71) (dec_false fact268) (dec_false Shared01.fact56) (dec_false Shared01.fact54) (dec_false Shared01.fact53) (dec_true Shared01.fact52) (dec_true Shared01.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨Shared01.fact45, Shared01.fact75⟩, realises72⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨fact269, fact270, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact273, fact282, fact283, fact284, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact298, fact297, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact273) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact298) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨fact303, fact304⟩, realises75⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
