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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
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
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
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
  propLogic26 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic26 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic68 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic68 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact16 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact18 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact6 fact17 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
theorem fact19 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact19 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact21 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact22 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact23 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact24 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic33 _ _ fact23 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact25 : LindelofSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact26 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact25 fact20 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact27 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic38 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact28 : T2Space ℕ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact29 : T1Space ℕ :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact30 : T1Space (ℕ → ℕ) :=
  propLogic33 _ _ fact29 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact31 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic40 _ _ _ _ fact20 fact24 fact30 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact32 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact33 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic24 _ _ _ fact22 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact34 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic69 _ _ _ _ fact33 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact35 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact36 : T0Space ℕ :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact37 : TotallySeparatedSpace ℕ :=
  propLogic41 _ _ _ fact19 fact36 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact38 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact39 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact38 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact40 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact41 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic81 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact42 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic83 _ _ fact41 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact43 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h81 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h80 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic40 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact20 fact24 fact30 h81
    exact h80
theorem fact44 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact2 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact45 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic45 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact46 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact47 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact48 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact49 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic38 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact50 : Countable ℕ :=
  have h97 : Countable ℕ := inferInstance
  let : Countable ℕ := h97
  (by
    let X := ℕ
    let h_countable := h97
    exact (inferInstance))
theorem fact51 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact52 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact51 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact53 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic84 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact54 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic23 _ _ _ fact50 fact29 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact55 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic33 _ _ fact54 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact56 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic25 _ _ _ _ fact24 fact10 fact21 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact57 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact58 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact59 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact60 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact61 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact62 : BaireSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact59 fact61 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact63 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact64 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact60 fact63 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact65 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact66 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact67 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact68 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact69 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact59 fact68 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact70 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ fact66 fact70 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic111 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact73 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact74 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact75 : T1Space TopologyByExample.CombSpace :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact76 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact77 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ _ _ _ fact73 fact61 fact75 fact76 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact78 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact79 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact78 fact69 fact61 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact80 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact81 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem fact82 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact83 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact84 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact85 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic8 _ _ _ _ fact66 fact75 fact85 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact87 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact88 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h155 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h154 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact66 fact82 h155
  exact h154
theorem fact90 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact91 : NormalSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact58 fact74 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
theorem fact92 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic72 _ _ _ _ _ fact74 fact62 fact73 fact67 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact93 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact94 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact66 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact95 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact58 fact94 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact96 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ fact75 fact94 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ fact93 fact85 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact100 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact101 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact66 fact88 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact103 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact104 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact106 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact107 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact108 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact109 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact110 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact112 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact113 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact114 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact113 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact115 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact116 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact117 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact118 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact120 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact121 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact122 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact123 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h199 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h198 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic19 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact121 fact117 h199
  exact h198
theorem fact124 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact125 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact126 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact127 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact128 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition129 : Nonempty TopologyByExample.CompactCubes := by
  have h210 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h210
theorem fact130 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h211 : Nonempty TopologyByExample.CompactCubes := condition129
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact131 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic14 _ _ _ _ _ fact127 fact103 fact128 fact130 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact132 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact133 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact134 : T1Space TopologyByExample.CompactCubes :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact136 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact137 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic16 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact138 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact139 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact140 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic25 _ _ _ _ fact121 fact107 fact112 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact141 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic20 _ _ _ fact122 fact114 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact142 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact143 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact142 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact144 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact145 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact146 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
theorem fact147 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact148 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact149 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact150 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact149 fact150 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact152 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact153 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic17 _ _ _ fact149 fact150 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact154 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact155 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic112 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
theorem fact156 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact157 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact158 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact159 : NormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact160 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic41 _ _ _ fact159 fact146 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
theorem fact161 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact162 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact163 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact145 fact162 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact164 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact165 : T1Space TopologyByExample.MetricFan :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact166 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic40 _ _ _ _ fact153 fact163 fact165 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
theorem fact167 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact168 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact169 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact170 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact171 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h277 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h276 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic40 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact153 fact163 fact165 h277
    exact h276
theorem fact173 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic71 _ _ _ fact153 fact143 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact174 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact175 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
theorem fact176 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact149 fact165 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact177 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
theorem fact178 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact179 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact180 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact181 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact182 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact183 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact184 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic23 _ _ _ fact145 fact165 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact185 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic41 _ _ _ fact153 fact183 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic25 _ _ _ _ fact163 fact152 fact156 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact187 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact188 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact189 : CompactSpace Unit :=
  propLogic34 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact190 : Subsingleton Unit := inferInstance
theorem fact191 : DiscreteTopology Unit :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact193 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact194 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact195 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact196 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact197 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact198 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition199 : Nonempty Unit := by
  have h319 : Nonempty Unit := inferInstance
  exact h319
theorem fact200 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h320 : Nonempty Unit := condition199
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact201 : LocallyCompactSpace Unit :=
  propLogic17 _ _ _ fact195 fact189 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact202 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact203 : T2Space Unit :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact204 : NormalSpace Unit :=
  propLogic13 _ _ _ fact189 fact203 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact205 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic28 _ _ fact200 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact206 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact207 : TopologyByExample.PunctiformSpace Unit :=
  propLogic113 _ _ _ fact188 fact206 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact208 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact209 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact210 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact211 : T1Space Unit :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact212 : TotallyDisconnectedSpace Unit :=
  propLogic23 _ _ _ fact189 fact207 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic17 _ _ _ fact204 fact197 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact214 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact215 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact216 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact218 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact219 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact220 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic55 _ _ fact218 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact221 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact215 fact220 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact222 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact223 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic114 _ _ _ _ fact221 fact222 fact219 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact224 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact225 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact226 : T2Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact227 : T1Space TopologyByExample.PolCompactum :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact228 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic115 _ _ _ _ _ fact225 fact222 fact227 fact224 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact229 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact230 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact231 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact232 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact233 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact234 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact231 fact233 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact234 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact236 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact237 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact238 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact239 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact240 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition241 : Nonempty (ℕ → unitInterval) := by
  have h381 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition242 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h383 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h383
theorem fact243 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h382 : Nonempty (ℕ → unitInterval) := condition241
  have _h384 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic32 _ _ _ fact240 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact244 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact245 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact246 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact245 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact247 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact248 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact249 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact246 fact248 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact250 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact251 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact252 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic33 _ _ fact251 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact253 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact231 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact254 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact255 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact254 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact256 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact257 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic57 _ _ _ _ fact252 fact255 fact256 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact258 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h407 : Nonempty (ℕ → unitInterval) := condition241
  have _h408 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact257 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact259 : CompactSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact232 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact260 : T2Space unitInterval :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact261 : T2Space (ℕ → unitInterval) :=
  propLogic33 _ _ fact260 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact262 : NormalSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact259 fact261 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → unitInterval)))
theorem fact263 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ _ fact262 fact256 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact264 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact265 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h423 : Nonempty (ℕ → unitInterval) := condition241
  have _h424 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact264 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact266 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact267 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact268 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic38 _ _ fact267 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact269 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h431 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic39 _ _ fact268 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact271 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact272 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact273 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact272 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic24 _ _ _ fact271 fact273 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic68 _ _ fact274 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact276 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact277 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact278 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact279 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact280 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h448 : Nonempty (ℕ → unitInterval) := condition241
  have _h449 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic116 _ _ _ fact275 fact279 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact281 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h452 : Nonempty (ℕ → unitInterval) := condition241
  have _h453 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact263 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact282 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact283 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic104 _ _ _ fact282 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact285 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact286 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic19 _ _ _ fact285 fact268 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact287 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic43 _ _ _ fact286 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact288 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact289 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h464 : Nonempty (ℕ → unitInterval) := condition241
  have _h465 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic104 _ _ _ fact288 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact290 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact291 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact292 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ _ fact291 fact245 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact293 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact294 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact295 : BaireSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact296 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic46 _ _ fact232 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact297 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact298 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic72 _ _ _ _ _ fact261 fact295 fact296 fact297 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact299 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact300 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic48 _ _ _ fact298 fact299 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact301 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact302 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact303 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact302 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact304 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact303 fact247 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact305 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact306 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h492 : Nonempty (ℕ → unitInterval) := condition241
  have _h493 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact305 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact307 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact308 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h496 : Nonempty (ℕ → unitInterval) := condition241
  have _h497 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact307 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact309 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic38 _ _ fact267 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact310 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h502 : Nonempty (ℕ → unitInterval) := condition241
  have _h503 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic43 _ _ _ fact309 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact311 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact312 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact313 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic55 _ _ fact312 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact314 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic13 _ _ _ fact311 fact313 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact315 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact252 fact314 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact316 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic55 _ _ fact272 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact317 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic33 _ _ fact316 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact318 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact317 fact313 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact319 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact320 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact296 fact319 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact321 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact322 : T1Space unitInterval :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact323 : T1Space (ℕ → unitInterval) :=
  propLogic33 _ _ fact322 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact324 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact325 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact326 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact323 fact325 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact327 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic34 _ _ _ fact261 fact324 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact328 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact329 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact328 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact330 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic68 _ _ fact329 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact331 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h540 : Nonempty (ℕ → unitInterval) := condition241
  have _h541 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic43 _ _ _ fact330 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact332 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h544 : Nonempty (ℕ → unitInterval) := condition241
  have _h545 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic43 _ _ _ fact275 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact333 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact334 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic68 _ _ fact333 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact335 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h552 : Nonempty (ℕ → unitInterval) := condition241
  have _h553 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic43 _ _ _ fact334 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact336 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h556 : Nonempty (ℕ → unitInterval) := condition241
  have _h557 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic50 _ _ _ fact256 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact337 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h560 : Nonempty (ℕ → unitInterval) := condition241
  have _h561 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic32 _ _ _ fact239 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact338 : T0Space unitInterval :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact339 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic15 _ _ _ fact338 fact333 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact340 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic68 _ _ fact339 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact341 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h570 : Nonempty (ℕ → unitInterval) := condition241
  have _h571 : Nonempty TopologyByExample.RationalTangentDisc := condition242
  propLogic43 _ _ _ fact340 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact342 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact343 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact344 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact345 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact346 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact343 fact345 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact347 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact348 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact349 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact344 fact348 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact350 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact351 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact352 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact353 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact345 fact348 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact354 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact355 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ _ _ _ _ fact349 fact352 fact350 fact353 fact354 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact356 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact357 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact358 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ _ fact357 fact351 fact345 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact359 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact360 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact361 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact362 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact363 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact364 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic19 _ _ _ fact363 fact359 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact365 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic13 _ _ _ fact342 fact365 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic72 _ _ _ _ _ fact365 fact346 fact367 fact361 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact369 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact370 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact371 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic111 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact362 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact342 fact372 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact374 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact363 fact370 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact375 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact376 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic16 _ _ _ fact375 fact372 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact378 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic17 _ _ _ fact366 fact357 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic18 _ _ _ _ fact351 fact375 fact360 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact381 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact382 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact383 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact382 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact384 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact385 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact381 fact384 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact386 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact387 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic57 _ _ _ _ fact385 fact383 fact386 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact388 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact389 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact390 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact391 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact388 fact390 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact392 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic26 _ _ _ fact391 fact386 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact393 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact394 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact395 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact396 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact397 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic28 _ _ fact396 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact398 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact399 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact400 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact401 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact402 : Finite Bool :=
  have h661 : Finite Bool := inferInstance
  let : Finite Bool := h661
  (by
    let X := Bool
    let h_finite := h661
    exact (inferInstance))
theorem fact403 : CompactSpace Bool :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact404 : CompactSpace (ℕ → Bool) :=
  propLogic33 _ _ fact403 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact405 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact404 fact403 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact406 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic33 _ _ fact407 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact408 fact407 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact410 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact411 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact408 fact410 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact412 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact413 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic34 _ _ _ fact411 fact412 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact414 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact415 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact416 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic27 _ _ _ fact414 fact415 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact417 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic86 _ _ _ fact416 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact418 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact419 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact420 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic44 _ _ _ fact419 fact403 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact421 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact420 fact419 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact422 : ¬(Subsingleton Bool) :=
  have h696 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h696
  (by
    let X := Bool
    let h_nontrivial := h696
    exact (not_subsingleton X))
theorem fact423 : ¬(PreconnectedSpace Bool) :=
  propLogic26 _ _ _ fact406 fact422 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact424 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic45 _ _ _ fact423 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact425 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic43 _ _ _ fact424 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact426 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact427 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact428 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact429 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic33 _ _ fact428 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact430 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact429 fact428 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact431 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic46 _ _ fact403 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact432 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact433 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact431 fact432 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact434 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact435 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact434 fact404 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact436 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact437 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact434 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact438 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact436 fact437 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact439 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact438 fact408 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact440 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact441 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact440 fact411 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact442 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact443 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact444 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact445 : TopologicalSpace.SeparableSpace Circle :=
  propLogic17 _ _ _ fact444 fact434 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact446 : SecondCountableTopology Circle :=
  propLogic13 _ _ _ fact436 fact445 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact447 : RegularSpace Circle :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact448 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact443 fact446 fact447 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact449 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact450 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact451 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact448 fact450 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact452 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact453 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact442 fact452 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact454 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic38 _ _ fact422 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact455 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic58 _ _ _ fact454 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact456 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact457 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact456 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact458 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact459 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact443 fact458 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact460 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact461 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact462 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact460 fact461 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact463 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact464 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact465 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact466 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact467 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact466 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact468 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic19 _ _ _ fact465 fact467 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact469 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact470 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact471 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact472 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic19 _ _ _ fact471 fact454 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact473 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact468 fact472 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact474 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact434 fact404 fact466 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact475 : LocallyCompactSpace Circle :=
  propLogic17 _ _ _ fact444 fact434 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact476 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact475 fact420 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact477 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic58 _ _ _ fact424 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact478 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact479 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact478 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact480 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic38 _ _ fact422 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact481 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic58 _ _ _ fact480 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact482 : SecondCountableTopology (ℕ → Bool) :=
  propLogic33 _ _ fact427 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact483 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact446 fact482 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact484 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact445 fact429 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact485 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact434 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact486 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact485 fact431 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact487 : T2Space Circle :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact488 : T1Space Circle :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact489 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact490 : T2Space Bool :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact491 : T1Space Bool :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact492 : T1Space (ℕ → Bool) :=
  propLogic33 _ _ fact491 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact493 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact488 fact492 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact494 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact478 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact495 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact494 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact496 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition497 : Nonempty Circle := by
  have h818 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h818
theorem fact498 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h819 : Nonempty Circle := condition497
  propLogic21 _ _ fact496 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact499 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact498 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact500 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact494 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact501 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact500 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact502 : NormalSpace Circle :=
  propLogic13 _ _ _ fact434 fact487 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact503 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic17 _ _ _ fact502 fact443 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact504 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact505 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h833 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h832 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact504 h833
    exact h832
theorem fact506 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic25 _ _ _ _ fact482 fact505 fact450 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact507 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ fact503 fact506 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact508 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic22 _ _ _ _ _ fact434 fact487 fact436 fact466 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact509 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic59 _ _ _ fact508 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
