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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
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
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic1 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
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
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact19 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact18 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact20 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact22 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic7 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition23 : Nonempty (ℕ → ℕ) := by
  have h45 : Nonempty (ℕ → ℕ) := inferInstance
  exact h45
theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h46 : Nonempty (ℕ → ℕ) := condition23
  propLogic8 _ _ _ _ _ fact6 fact19 fact21 fact22 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact25 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact26 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact27 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact28 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic3 _ _ fact27 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact29 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact30 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic9 _ _ _ fact29 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact31 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic10 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact32 : T2Space ℕ :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact33 : T1Space ℕ :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact34 : T1Space (ℕ → ℕ) :=
  propLogic3 _ _ fact33 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact35 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic11 _ _ _ _ fact21 fact28 fact34 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic12 _ _ _ fact26 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic13 _ _ _ _ fact37 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact39 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact40 : T0Space ℕ :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact41 : TotallySeparatedSpace ℕ :=
  propLogic14 _ _ _ fact20 fact40 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact42 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact43 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact42 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact44 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic15 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact46 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h89 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h88 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic11 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact21 fact28 fact34 h89
    exact h88
theorem fact47 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic16 _ _ _ fact2 («conditional_rule.countable-power-locally-compact» (X := (ℕ)))
theorem fact48 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic16 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact49 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact50 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact51 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact52 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic10 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact53 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact54 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic18 _ _ _ fact17 fact33 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact55 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact54 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact56 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact28 fact10 fact25 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact57 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact58 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact59 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact59 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact61 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact62 : Finite Bool :=
  have h120 : Finite Bool := inferInstance
  let : Finite Bool := h120
  (by
    let X := Bool
    let h_finite := h120
    exact (inferInstance))
theorem fact63 : CompactSpace Bool :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact64 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact63 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact65 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact66 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h124 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h123 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact65 h124
    exact h123
theorem fact67 : ¬(Subsingleton Bool) :=
  have h128 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h128
  (by
    let X := Bool
    let h_nontrivial := h128
    exact (not_subsingleton X))
theorem fact68 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact58 fact67 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact69 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact68 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact70 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact72 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact73 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact74 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact73 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact75 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact76 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact77 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact76 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact78 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic18 _ _ _ fact58 fact62 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact79 : T1Space Bool :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact80 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact79 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact81 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact82 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact83 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact84 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact85 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic10 _ _ fact67 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic20 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition87 : Nonempty (ℕ → Bool) := by
  have h162 : Nonempty (ℕ → Bool) := inferInstance
  exact h162
theorem fact88 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h163 : Nonempty (ℕ → Bool) := condition87
  propLogic21 _ _ _ _ _ _ fact64 fact74 fact77 fact80 fact86 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact89 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact90 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact91 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact92 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact93 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic22 _ _ _ fact81 fact67 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact94 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic13 _ _ _ _ fact93 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact95 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact96 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic22 _ _ _ fact58 fact67 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact97 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic23 _ _ fact96 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact98 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact99 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact100 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ _ fact99 fact63 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact101 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ fact68 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact102 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact103 : T2Space Bool :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact104 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact103 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact105 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact63 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact106 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic26 _ _ _ _ _ fact104 fact61 fact105 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact107 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact108 : TotallyDisconnectedSpace Bool :=
  propLogic27 _ _ _ _ fact63 fact75 fact107 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact109 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact110 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact111 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact112 : RegularSpace Bool :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact113 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact112 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact114 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic28 _ _ _ _ _ fact74 fact60 fact77 fact85 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact115 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic10 _ _ fact67 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact116 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact117 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact116 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact118 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact119 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact120 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact108 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact121 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact122 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact121 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact123 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact124 : TotallySeparatedSpace Bool :=
  propLogic29 _ _ _ fact123 fact68 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact125 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact124 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact126 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ _ _ fact77 fact66 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact127 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact128 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact129 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact130 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact131 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact132 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact133 : LocallyCompactSpace ℕ :=
  propLogic14 _ _ _ fact132 fact26 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact134 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact135 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact136 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact137 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact138 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact139 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact140 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact141 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic30 _ _ _ fact39 fact128 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact142 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic22 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact143 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact144 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact145 : LindelofSpace ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact146 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h274 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h273 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic4 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 h274
    exact h273
theorem fact147 : NormalSpace ℕ :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic31 _ _ fact141 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact149 : RegularSpace ℕ :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact150 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact151 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact152 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic32 _ _ _ fact147 fact138 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact153 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact154 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact155 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact156 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact157 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact159 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact160 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact161 : CompactSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact155 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact162 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact163 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact164 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact163 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact165 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact166 : T2Space unitInterval :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact167 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact168 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact169 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact170 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact171 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact168 fact170 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact172 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ _ _ _ fact166 fact171 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact173 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic34 _ _ _ _ _ fact166 fact171 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact174 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact175 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact176 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact177 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic10 _ _ fact176 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact179 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact180 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact181 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic20 _ _ _ fact180 fact177 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact182 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact183 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact184 : LocallyCompactSpace unitInterval :=
  propLogic32 _ _ _ fact183 fact155 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact185 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ _ fact184 fact155 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact186 : LocallyConnectedSpace unitInterval :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact187 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic24 _ _ _ fact186 fact163 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact188 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact166 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact189 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact155 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact190 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic35 _ _ _ _ _ fact188 fact159 fact189 fact165 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact191 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact192 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact193 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact192 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact194 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact171 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact195 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact196 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact197 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic10 _ _ fact176 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact198 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact199 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact200 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact199 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact201 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic36 _ _ fact169 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact202 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact201 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact203 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact204 : T1Space unitInterval :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact205 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact204 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact206 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact207 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact206 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact208 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact207 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact209 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact210 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact209 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact211 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact212 : T0Space unitInterval :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact213 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic37 _ _ _ fact212 fact209 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact214 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact213 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact215 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact216 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact217 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact218 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact219 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact220 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact221 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact222 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact223 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact224 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact225 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic38 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact226 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact227 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact228 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact229 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact228 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact230 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact231 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic39 _ _ _ _ _ fact225 fact227 fact229 fact230 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact232 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact233 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic40 _ _ _ _ fact232 fact221 fact227 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact234 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact235 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h403 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h402 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic20 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact221 fact234 h403
  exact h402
theorem fact236 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact237 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h407 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h407
theorem fact239 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h408 : Nonempty TopologyByExample.OpenRigidDendrite := condition238
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact240 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic41 _ _ _ _ fact220 fact229 fact239 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact241 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact242 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact243 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic9 _ _ _ fact242 fact228 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact244 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic35 _ _ _ _ _ fact228 fact216 fact225 fact218 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact245 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic37 _ _ _ fact219 fact239 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact246 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact247 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact248 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic42 _ _ _ _ fact229 fact247 fact239 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact249 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact250 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact251 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact250 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact252 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic32 _ _ _ fact243 fact232 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact253 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic43 _ _ _ _ fact221 fact229 fact234 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact254 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact255 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact254 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact256 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact256 fact256 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact258 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact259 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact260 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact261 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact260 fact260 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact262 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact263 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact262 fact262 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact264 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact259 fact259 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact265 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact266 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact265 fact265 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact267 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact268 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact267 fact267 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact269 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact270 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact271 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact272 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact273 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact274 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition275 : Nonempty ℝ := by
  have h465 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h465
theorem fact276 : ¬(Subsingleton ℝ) :=
  have _h466 : Nonempty ℝ := condition275
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact277 : ¬(DiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact273 fact276 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact278 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic20 _ _ _ fact271 fact277 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic47 _ _ fact278 fact278 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact280 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact281 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h472 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h471 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic48 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact280 fact280 fact254 fact254 h472
    exact h471
theorem fact282 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact283 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact284 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact283 fact283 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact285 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact286 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact285 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact287 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact288 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact287 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact289 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact290 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact291 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact290 fact290 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact292 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact293 : T2Space ℝ :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact294 : T1Space ℝ :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact295 : T1Space (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact294 fact294 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact296 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact297 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact296 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact298 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic37 _ _ _ fact272 fact276 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact298 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact300 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact301 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact300 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact302 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h508 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h507 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact280 h508
    exact h507
theorem fact303 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact289 fact302 fact260 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic45 _ _ fact303 fact303 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact305 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact306 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic49 _ _ _ fact273 fact305 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact307 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic44 _ _ fact306 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact308 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact309 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact310 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact311 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact312 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact313 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact314 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact315 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact316 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact317 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact318 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact319 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact310 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact321 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic50 _ _ _ _ fact320 fact309 fact319 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact323 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic38 _ _ _ fact313 fact320 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact324 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact325 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic51 _ _ _ _ fact323 fact315 fact324 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact326 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact327 : T2Space TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact328 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic9 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact329 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact328 fact324 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact330 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact331 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic52 _ _ _ fact321 fact319 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact332 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact333 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact334 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact335 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact336 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic53 _ _ _ _ fact318 fact313 fact310 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact337 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition339 : Nonempty TopologyByExample.RigidRealPower := by
  have h562 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h562
theorem fact340 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h563 : Nonempty TopologyByExample.RigidRealPower := condition339
  propLogic5 _ _ fact334 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic37 _ _ _ fact317 fact340 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact342 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact343 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact323 fact310 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact344 : T0Space TopologyByExample.RigidRealPower :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact345 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact346 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact347 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic49 _ _ _ fact335 fact310 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact348 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic37 _ _ _ fact344 fact346 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact349 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact350 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact351 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact352 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact349 fact351 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact353 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact354 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact355 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact353 fact355 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact356 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact358 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact352 fact357 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact359 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact360 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact359 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact361 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact353 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact362 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact363 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact364 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact365 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ _ fact360 fact363 fact364 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic55 _ _ _ fact365 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact354 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact368 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact369 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact368 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact370 : NormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic38 _ _ _ fact367 fact369 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact371 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic0 _ _ _ fact370 fact364 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact373 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic55 _ _ _ fact372 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact374 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact375 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact376 : ¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact375 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact377 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact378 : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact377 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic55 _ _ _ fact371 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact381 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic57 _ _ _ fact381 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact383 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic55 _ _ _ fact382 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact384 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact385 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact386 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact387 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact388 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact389 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic41 _ _ _ _ fact384 fact386 fact388 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition390 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h639 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h639
theorem fact391 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h640 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition390
  propLogic58 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact392 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic59 _ _ _ fact389 fact391 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact393 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact394 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact393 fact351 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact395 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact396 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact395 fact355 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact397 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic24 _ _ _ fact396 fact354 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact398 : LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact394 fact397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact399 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact374 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact400 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact401 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact402 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact401 fact393 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact403 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic60 _ _ _ _ _ fact400 fact402 fact403 fact388 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact405 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact404 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact406 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact407 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact408 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic49 _ _ _ fact384 fact375 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact409 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic22 _ _ _ fact350 fact408 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact410 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic61 _ _ _ _ _ _ _ _ fact400 fact393 fact406 fact402 fact407 fact409 fact374 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
theorem fact411 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic37 _ _ _ fact384 fact410 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact412 : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact411 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact413 : ¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact409 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact414 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h683 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition390
  propLogic62 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact415 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact414 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact416 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic64 _ _ _ fact386 fact408 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact417 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact416 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact418 : SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact406 fact360 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact419 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact420 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact421 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact420 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact422 : TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact419 fact421 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact423 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic25 _ _ fact354 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact424 : SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact403 fact423 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact425 : ¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact408 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact426 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact427 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact426 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact428 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic54 _ _ _ fact385 fact427 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact429 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact408 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact430 : ¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact429 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact431 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic55 _ _ _ fact364 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact432 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic43 _ _ _ _ fact406 fact386 fact377 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact433 : ¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic56 _ _ _ fact432 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact434 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic65 _ _ _ fact2 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact435 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact60 fact5 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition436 : Nonempty ℕ := by
  have h727 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h727
  have h726 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h727
    exact (inferInstance))
  exact h726
theorem fact437 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h725 : Nonempty (ℕ → Bool) := condition87
  have _h728 : Nonempty ℕ := condition436
  propLogic67 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact438 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h732 : Nonempty (ℕ → Bool) := condition87
  have _h733 : Nonempty ℕ := condition436
  propLogic67 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact439 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact438 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact440 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic68 _ _ _ fact88 fact135 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact441 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact90 fact136 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact442 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact91 fact137 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact443 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact85 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact444 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact89 fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact445 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact92 fact138 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact446 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact437 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact447 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact95 fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact448 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic70 _ _ _ fact141 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact449 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact74 fact20 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact450 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact77 fact27 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact451 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact80 fact33 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact452 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h761 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h754 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic11 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact449 fact450 fact451 h761
    exact h754
theorem fact453 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact100 fact133 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact454 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact101 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact455 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic69 _ _ _ fact106 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact456 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact117 fact18 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact457 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact105 fact151 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact458 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact120 fact42 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact459 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic66 _ _ _ fact126 fact152 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact460 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact60 fact356 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact461 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact462 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact463 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact464 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic20 _ _ _ fact461 fact463 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact465 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic71 _ _ _ fact86 fact464 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact466 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact100 fact396 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact467 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic69 _ _ _ fact106 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact468 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact354 fact381 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact469 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic65 _ _ _ fact468 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact470 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact117 fact420 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact471 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic66 _ _ _ fact122 fact426 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact472 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h798 : Nonempty ℝ := condition275
  have _h799 : Nonempty ℝ := condition275
  propLogic44 _ _ fact254 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact473 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact472 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact474 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact256 fact256 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact475 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact474 fact60 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact476 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact477 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic68 _ _ _ fact476 fact88 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact478 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact260 fact260 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact479 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact478 fact90 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact480 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact481 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact480 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact482 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact85 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact483 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact484 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact483 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact485 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact486 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact485 fact92 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact487 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact488 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact487 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact489 : LocallyCompactSpace ℝ :=
  propLogic18 _ _ _ fact273 fact259 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact490 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact489 fact489 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact491 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact490 fact100 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact492 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact101 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact493 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h832 : Nonempty ℝ := condition275
  have _h833 : Nonempty ℝ := condition275
  propLogic73 _ _ fact287 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact494 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact493 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact495 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ fact115 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact496 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact290 fact290 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact497 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact496 fact117 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact498 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact499 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact498 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact500 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact499 fact499 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact501 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact500 fact105 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact502 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h850 : Nonempty ℝ := condition275
  have _h851 : Nonempty ℝ := condition275
  propLogic44 _ _ fact296 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact503 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact502 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact504 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h856 : Nonempty ℝ := condition275
  have _h857 : Nonempty ℝ := condition275
  propLogic44 _ _ fact298 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact505 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact504 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact506 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h862 : Nonempty ℝ := condition275
  have _h863 : Nonempty ℝ := condition275
  propLogic44 _ _ fact300 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact507 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact506 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact508 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact509 : RegularSpace ℝ :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact510 : RegularSpace (ℝ × ℝ) :=
  propLogic72 _ _ fact509 fact509 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact511 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact512 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic72 _ _ fact511 fact511 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact513 : NormalSpace (ℝ × ℝ) :=
  propLogic9 _ _ _ fact510 fact512 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact514 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic32 _ _ _ fact513 fact485 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact515 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic66 _ _ _ fact514 fact126 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact516 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h884 : Nonempty ℝ := condition275
  have _h885 : Nonempty ℝ := condition275
  propLogic44 _ _ fact306 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact517 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ fact516 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
