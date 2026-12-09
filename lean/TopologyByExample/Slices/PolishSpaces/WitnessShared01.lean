/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TangentDiscArcs
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  (by
    let X := ℕ
    let h_infinite := h5
    exact (Infinite.not_finite))
theorem fact2 : ¬(CompactSpace ℕ) :=
  propLogic3 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic3 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact16 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact17 : Countable ℕ :=
  have h36 : Countable ℕ := inferInstance
  let : Countable ℕ := h36
  (by
    let X := ℕ
    let h_countable := h36
    exact (inferInstance))
theorem fact18 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact19 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact18 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact20 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact22 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic71 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact23 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h45 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic72 _ _ _ _ _ fact6 fact19 fact21 fact22 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact24 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact25 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact26 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact27 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic1 _ _ fact26 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact28 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact29 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact28 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact30 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic7 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact31 : T2Space ℕ :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact32 : T1Space ℕ :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact33 : T1Space (ℕ → ℕ) :=
  propLogic1 _ _ fact32 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact34 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic73 _ _ _ _ fact21 fact27 fact33 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact35 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact36 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic24 _ _ _ fact25 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic11 _ _ _ _ fact36 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact38 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact39 : T0Space ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact40 : TotallySeparatedSpace ℕ :=
  propLogic32 _ _ _ fact20 fact39 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact41 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact42 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact41 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact43 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic74 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact45 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ fact2 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact46 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact47 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact48 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact49 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact50 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact51 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact52 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact53 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact54 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic34 _ _ _ fact17 fact32 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact55 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact54 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact56 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact27 fact10 fact24 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact57 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact58 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact59 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact60 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact61 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact62 : BaireSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact59 fact61 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact63 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact64 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact60 fact63 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact65 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact66 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact67 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact68 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact69 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact70 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact71 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact59 fact70 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact72 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact73 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic76 _ _ _ _ _ fact68 fact71 fact62 fact72 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact74 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact75 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact76 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact77 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact78 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic20 _ _ _ _ _ fact74 fact61 fact76 fact77 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact79 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact80 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact79 fact71 fact61 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact81 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact82 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact83 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact84 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact85 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic28 _ _ _ _ fact68 fact76 fact84 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact86 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact87 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact86 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact88 : TopologyByExample.KCSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h158 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h157 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic53 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact68 fact81 h158
  exact h157
theorem fact90 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic58 _ _ _ _ _ fact75 fact62 fact74 fact69 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact92 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact93 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ fact68 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact94 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact58 fact93 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact95 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact96 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic36 _ _ _ fact76 fact93 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact97 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact98 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic57 _ _ _ fact92 fact84 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact99 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact100 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact71 fact66 fact80 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact101 : TopologyByExample.WellFilteredSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CombSpace)))
theorem fact102 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ fact68 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact104 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact105 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact106 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact107 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact108 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact107 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact109 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact106 fact108 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact110 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact105 fact108 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact112 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact113 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact114 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact115 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact116 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact117 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact118 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact119 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h203 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact120 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic28 _ _ _ _ fact113 fact118 fact119 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact121 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact122 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact123 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact106 fact108 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact124 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact125 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact126 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact107 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact127 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ _ _ fact117 fact109 fact126 fact119 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic57 _ _ _ fact112 fact119 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact129 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact130 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact131 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ _ fact104 fact119 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact132 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact133 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact134 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact135 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact136 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic30 _ _ _ fact113 fact121 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact137 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h237 : Nonempty (ℕ → Bool) := inferInstance
  have h239 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h239
  have _h238 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h239
    exact (inferInstance))
  propLogic59 _ _ _ fact2 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact138 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact139 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact139 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact140 fact5 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact142 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact143 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h250 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h249 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact142 h250
    exact h249
theorem fact144 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h252 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h252
  have _h251 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h252
    exact (inferInstance))
  propLogic77 _ _ _ fact0 fact143 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact145 : Finite Bool :=
  have h259 : Finite Bool := inferInstance
  let : Finite Bool := h259
  (by
    let X := Bool
    let h_finite := h259
    exact (inferInstance))
theorem fact146 : CompactSpace Bool :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact147 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact146 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact148 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact149 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact148 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact150 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact151 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact152 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact151 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact153 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact154 : T2Space Bool :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact155 : T1Space Bool :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact156 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact155 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact157 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact158 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact159 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact160 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact161 : ¬(Subsingleton Bool) :=
  have h287 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h287
  (by
    let X := Bool
    let h_nontrivial := h287
    exact (not_subsingleton X))
theorem fact162 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact161 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact163 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact160 fact162 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact164 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h290 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ _ _ _ _ fact147 fact149 fact152 fact156 fact163 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic78 _ _ _ _ _ fact164 fact0 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact166 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact167 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact168 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact169 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact170 : LindelofSpace ℕ :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact171 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic79 _ _ _ _ _ fact147 fact170 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact172 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact149 fact20 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact173 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic13 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact174 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h309 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h309
  have _h308 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h309
    exact (inferInstance))
  propLogic80 _ _ fact162 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact175 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact176 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic63 _ _ _ fact163 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact177 : RegularSpace Bool :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact178 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact177 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact179 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact146 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact180 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact181 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact182 : LocallyCompactSpace ℕ :=
  propLogic32 _ _ _ fact181 fact25 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact183 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact180 fact182 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact184 : ¬(PreconnectedSpace Bool) :=
  propLogic3 _ _ _ fact138 fact161 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact185 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact184 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact186 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h334 : Nonempty (ℕ → Bool) := inferInstance
  have h336 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h336
  have _h335 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h336
    exact (inferInstance))
  propLogic63 _ _ _ fact185 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact187 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact154 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact188 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact189 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact146 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact190 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ _ _ fact187 fact188 fact189 fact190 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact192 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact193 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic64 _ _ _ fact38 fact192 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact194 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic70 _ _ fact193 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact195 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic81 _ _ _ fact191 fact194 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact196 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ _ _ fact149 fact140 fact152 fact162 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact197 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h355 : Nonempty (ℕ → Bool) := inferInstance
  have h357 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h357
  have _h356 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h357
    exact (inferInstance))
  propLogic82 _ _ _ fact196 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact198 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact161 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact199 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have h364 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h364
  have _h363 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h364
    exact (inferInstance))
  propLogic63 _ _ _ fact198 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact200 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact152 fact26 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact201 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact202 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact201 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact203 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact202 fact18 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact204 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact205 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact189 fact204 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact206 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact207 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact146 fact150 fact206 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact208 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact207 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact209 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact208 fact41 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact210 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact211 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact210 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact212 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic62 _ _ _ fact211 fact54 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic19 _ _ _ _ fact200 fact144 fact169 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact214 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact215 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact216 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic62 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact140 fact217 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact219 : BaireSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact220 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact221 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact222 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h405 : Nonempty (ℕ → Bool) := inferInstance
  have _h406 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic59 _ _ _ fact221 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact223 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact153 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact224 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact223 fact216 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact225 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact226 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact227 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact228 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact229 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact189 fact228 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact230 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact231 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact227 fact230 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact232 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact152 fact231 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact233 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact234 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact187 fact233 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact235 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact236 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h432 : Nonempty (ℕ → Bool) := inferInstance
  have _h433 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic83 _ _ _ fact235 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ _ _ _ fact229 fact232 fact234 fact219 fact236 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact238 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic85 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact239 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact240 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact167 fact239 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact241 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact242 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic79 _ _ _ _ _ fact147 fact241 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact243 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact149 fact238 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact244 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic13 _ _ _ fact242 fact243 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact245 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h451 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic80 _ _ fact162 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact246 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact247 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic63 _ _ _ fact163 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact248 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h458 : Nonempty (ℕ → Bool) := inferInstance
  have _h459 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic63 _ _ _ fact185 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact249 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact250 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic81 _ _ _ fact191 fact249 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact251 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h464 : Nonempty (ℕ → Bool) := inferInstance
  have _h465 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic82 _ _ _ fact196 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact252 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h468 : Nonempty (ℕ → Bool) := inferInstance
  have _h469 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic63 _ _ _ fact198 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact253 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact254 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact202 fact253 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact255 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact256 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact215 fact255 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact257 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact208 fact256 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact258 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact227 fact255 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact259 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic62 _ _ _ fact211 fact258 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact260 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic19 _ _ _ _ fact232 fact226 fact240 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact261 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact262 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact263 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact264 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact265 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact266 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact267 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact269 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact271 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact273 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact275 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact276 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact277 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact278 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact279 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact280 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h507 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic5 _ _ fact276 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact281 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic28 _ _ _ _ fact269 fact279 fact280 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact282 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact283 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact285 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact286 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact287 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact286 fact273 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact290 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact291 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact292 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ fact284 fact273 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact293 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic86 _ _ fact270 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact294 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact265 fact293 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact296 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact297 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic19 _ _ _ _ fact294 fact267 fact271 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact298 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ fact283 fact272 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact299 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact300 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic87 _ _ fact299 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact301 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic41 _ _ fact302 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact304 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact305 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic41 _ _ fact304 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact306 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact307 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact308 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact309 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact310 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact311 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic41 _ _ fact310 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact312 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact313 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic88 _ _ _ _ fact311 fact307 fact312 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact314 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact315 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact316 : RegularSpace ℝ :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact317 : RegularSpace (ℕ → ℝ) :=
  propLogic41 _ _ fact316 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact318 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic89 _ _ _ _ fact311 fact317 fact313 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact319 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact320 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact321 : ¬(Subsingleton ℝ) :=
  have _h564 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact320 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact322 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic7 _ _ fact321 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact323 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact324 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact325 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact326 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic74 _ _ fact325 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact327 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic75 _ _ fact299 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact328 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact329 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact330 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact331 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact332 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact333 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic90 _ _ _ fact330 fact332 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic57 _ _ _ fact331 fact321 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact335 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic87 _ _ fact334 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact336 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact337 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic5 _ _ fact301 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact338 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact321 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact339 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact340 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic41 _ _ fact339 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact341 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic75 _ _ fact299 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact342 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact343 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact344 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic87 _ _ fact343 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact345 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact346 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic87 _ _ fact345 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact347 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact348 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic30 _ _ _ fact332 fact347 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact349 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic87 _ _ fact348 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact350 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact147 fact146 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact140 fact139 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact352 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic62 _ _ _ fact164 fact206 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact353 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact354 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic64 _ _ _ fact353 fact157 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact355 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact354 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact356 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact357 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact358 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact180 fact357 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact359 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic63 _ _ _ fact185 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact360 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact202 fact201 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact361 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact362 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact189 fact361 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact364 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact363 fact139 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact365 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact367 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact368 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact369 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact366 fact201 fact367 fact138 fact368 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact370 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact371 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact372 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact370 fact371 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact373 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact374 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact375 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic63 _ _ _ fact374 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact376 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic63 _ _ _ fact373 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact377 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact354 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact378 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact379 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact378 fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact380 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact381 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact382 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact380 fact381 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact383 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact384 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact385 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact386 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact387 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic21 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact388 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h670 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  propLogic5 _ _ fact367 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact389 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic35 _ _ _ _ _ fact383 fact384 fact387 fact388 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact390 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic63 _ _ _ fact389 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact391 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact365 fact151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact392 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact366 fact201 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact393 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact363 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact394 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact395 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact365 fact395 fact370 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact397 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h690 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h689 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact138 h690
    exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact398 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h691 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h688 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact397 h691
    exact h688
theorem fact399 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic19 _ _ _ _ fact151 fact398 fact371 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact400 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact396 fact399 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact401 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact402 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact403 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact404 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact405 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact406 : RegularSpace unitInterval :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact407 : BaireSpace unitInterval :=
  propLogic13 _ _ _ fact404 fact406 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact408 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact405 fact408 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact410 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact411 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h705 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h704 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact410 h705
    exact h704
theorem fact412 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact413 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact412 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact414 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact415 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact416 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact417 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact418 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact419 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact415 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact420 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2 _ _ fact418 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact421 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact422 : T2Space unitInterval :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact423 : T1Space unitInterval :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact424 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact425 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic28 _ _ _ _ fact413 fact423 fact424 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact426 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact427 : LocallyCompactSpace unitInterval :=
  propLogic13 _ _ _ fact406 fact408 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact428 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact429 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact430 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact431 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic58 _ _ _ _ _ fact422 fact407 fact430 fact414 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact432 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact433 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact434 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact435 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic23 _ _ _ fact426 fact419 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact436 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact437 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic86 _ _ fact415 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact438 : T0Space unitInterval :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact439 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact433 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact440 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic24 _ _ _ fact428 fact419 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact441 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact439 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact442 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact436 fact411 fact417 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact443 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic57 _ _ _ fact438 fact441 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
