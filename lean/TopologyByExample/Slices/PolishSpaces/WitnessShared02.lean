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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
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
  propLogic19 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic54 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact8 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact7 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact9 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact10 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact11 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace ℕ) :=
  propLogic19 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic54 _ _ fact12 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic54 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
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
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact19 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact18 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact21 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact20 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact22 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic94 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition23 : Nonempty (ℕ → ℕ) := by
  have h45 : Nonempty (ℕ → ℕ) := inferInstance
  exact h45
theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h46 : Nonempty (ℕ → ℕ) := condition23
  propLogic95 _ _ _ _ _ fact6 fact19 fact21 fact22 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact25 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact26 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact27 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact28 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic37 _ _ fact27 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact29 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact30 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact29 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact31 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic39 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact32 : T2Space ℕ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact33 : T1Space ℕ :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact34 : T1Space (ℕ → ℕ) :=
  propLogic37 _ _ fact33 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact35 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic25 _ _ _ _ fact21 fact28 fact34 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact36 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic33 _ _ _ fact26 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic55 _ _ _ _ fact37 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact39 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact40 : T0Space ℕ :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact41 : TotallySeparatedSpace ℕ :=
  propLogic20 _ _ _ fact20 fact40 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact42 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact43 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact42 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact44 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic83 _ _ fact22 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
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
    have h88 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic25 (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) fact21 fact28 fact34 h89
    exact h88
theorem fact47 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic84 _ _ fact2 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact48 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact49 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic52 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact50 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact51 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact52 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact53 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic39 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact54 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic84 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact55 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact56 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic24 _ _ _ fact17 fact33 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact57 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic37 _ _ fact56 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact58 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic16 _ _ _ _ fact28 fact10 fact25 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact59 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact60 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact61 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact62 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact63 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact64 : BaireSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact65 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact66 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact62 fact65 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact67 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact68 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact69 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact70 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact71 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic26 _ _ _ fact61 fact70 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact72 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact73 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic14 _ _ _ fact68 fact72 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic96 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact75 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact76 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact77 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact78 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact79 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ _ _ _ fact75 fact63 fact77 fact78 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact80 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact81 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact80 fact71 fact63 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact82 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact83 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact84 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact85 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic8 _ _ _ _ fact68 fact77 fact85 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact87 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact88 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h157 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h156 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact68 fact82 h157
  exact h156
theorem fact90 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic28 _ _ _ _ _ fact76 fact64 fact75 fact69 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact92 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact93 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact94 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact68 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact95 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact60 fact94 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact96 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ fact77 fact94 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic14 _ _ _ fact92 fact85 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact100 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact101 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact68 fact88 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact103 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact104 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact106 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact107 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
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
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact123 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h201 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h200 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact121 fact117 h201
  exact h200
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
  have h212 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h212
theorem fact130 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h213 : Nonempty TopologyByExample.CompactCubes := condition129
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact131 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic13 _ _ _ _ _ fact127 fact103 fact128 fact130 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact132 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact133 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact134 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact136 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact137 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic15 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact138 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact139 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact140 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic16 _ _ _ _ fact121 fact107 fact112 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact141 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic53 _ _ _ fact122 fact114 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact142 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic19 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact143 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact144 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact145 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h236 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h235 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 h236
    exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact146 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h237 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h234 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact145 h237
    exact h234
theorem fact147 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact148 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact149 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact150 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact151 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact152 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact153 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic88 _ _ _ fact39 fact143 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact154 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact155 : LindelofSpace ℕ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact156 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact157 : LocallyCompactSpace ℕ :=
  propLogic20 _ _ _ fact156 fact26 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact158 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic36 _ _ fact153 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact159 : RegularSpace ℕ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact160 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact161 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact162 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic16 _ _ _ _ fact27 fact146 fact149 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact163 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact164 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact165 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact166 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact167 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact169 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact170 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact171 : CompactSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact165 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact172 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact164 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact173 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact174 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact175 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact176 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact177 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact176 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact178 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact179 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact180 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact181 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic37 _ _ fact180 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact182 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact183 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic35 _ _ _ _ fact181 fact174 fact182 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact184 : RegularSpace unitInterval :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact185 : RegularSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact184 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact186 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact181 fact185 fact183 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact187 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact188 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact189 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact190 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic39 _ _ fact189 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact191 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact192 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact193 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact194 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic27 _ _ _ fact193 fact190 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact195 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact196 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic41 _ _ fact165 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact197 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact185 fact196 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact198 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact199 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact200 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic97 _ _ _ fact199 fact176 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact201 : T2Space unitInterval :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact202 : T2Space (ℕ → unitInterval) :=
  propLogic37 _ _ fact201 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact203 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic41 _ _ fact165 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact204 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic28 _ _ _ _ _ fact202 fact169 fact203 fact178 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact205 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact206 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact207 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact206 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact208 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact209 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact211 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic33 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact212 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact214 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact215 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact216 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic39 _ _ fact189 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact217 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic30 _ _ fact210 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact218 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact217 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact219 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact220 : T1Space unitInterval :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact221 : T1Space (ℕ → unitInterval) :=
  propLogic37 _ _ fact220 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact222 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact223 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact224 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact223 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact225 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact226 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact225 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact227 : T0Space unitInterval :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact228 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic14 _ _ _ fact227 fact225 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact229 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact228 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact230 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact231 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact232 : CompactSpace Unit :=
  propLogic21 _ _ _ fact230 fact231 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact233 : Subsingleton Unit := inferInstance
theorem fact234 : DiscreteTopology Unit :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact235 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact236 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact237 : PerfectlyNormalSpace Unit :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact238 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact239 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact240 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact241 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact242 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact243 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact244 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition245 : Nonempty Unit := by
  have h393 : Nonempty Unit := inferInstance
  exact h393
theorem fact246 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h394 : Nonempty Unit := condition245
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact247 : LocallyCompactSpace Unit :=
  propLogic22 _ _ _ fact241 fact232 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact248 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact249 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic36 _ _ fact246 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact250 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact251 : TopologyByExample.PunctiformSpace Unit :=
  propLogic98 _ _ _ fact231 fact250 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact252 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact253 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact254 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact255 : T2Space Unit :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact256 : T1Space Unit :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact257 : TotallyDisconnectedSpace Unit :=
  propLogic24 _ _ _ fact232 fact251 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact258 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic16 _ _ _ _ fact252 fact238 fact240 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact259 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition260 : Nonempty ℝ := by
  have h419 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h419
theorem fact261 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h420 : Nonempty ℝ := condition260
  have _h421 : Nonempty ℝ := condition260
  propLogic93 _ _ fact259 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact262 fact262 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact264 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact265 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact264 fact264 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact266 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact267 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact268 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact269 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact270 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact271 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact270 fact270 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact273 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact274 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact275 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact276 : ¬(Subsingleton ℝ) :=
  have _h442 : Nonempty ℝ := condition260
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact277 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact274 fact276 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact278 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h445 : Nonempty ℝ := condition260
  propLogic65 _ _ fact277 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact279 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact280 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact281 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact282 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact283 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact284 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27 _ _ _ fact284 fact277 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact286 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic93 _ _ fact285 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact287 : LocallyCompactSpace ℝ :=
  propLogic24 _ _ _ fact274 fact269 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact288 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact287 fact287 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact289 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact290 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact291 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact290 fact290 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact293 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic91 _ _ fact292 fact292 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact294 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact295 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h466 : Nonempty ℝ := condition260
  have _h467 : Nonempty ℝ := condition260
  propLogic100 _ _ fact294 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact296 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic101 _ _ _ fact269 fact294 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact297 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h472 : Nonempty ℝ := condition260
  have _h473 : Nonempty ℝ := condition260
  propLogic100 _ _ fact296 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact298 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact299 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact298 fact276 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact300 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h478 : Nonempty ℝ := condition260
  have _h479 : Nonempty ℝ := condition260
  propLogic93 _ _ fact299 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact301 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact302 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic99 _ _ fact301 fact301 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact303 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact304 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact303 fact303 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact305 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact306 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact305 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact307 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic99 _ _ fact306 fact306 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact308 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact309 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h496 : Nonempty ℝ := condition260
  have _h497 : Nonempty ℝ := condition260
  propLogic93 _ _ fact308 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact310 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic14 _ _ _ fact273 fact276 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h502 : Nonempty ℝ := condition260
  have _h503 : Nonempty ℝ := condition260
  propLogic93 _ _ fact310 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact312 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact313 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h508 : Nonempty ℝ := condition260
  have _h509 : Nonempty ℝ := condition260
  propLogic93 _ _ fact312 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic16 _ _ _ _ fact302 fact267 fact271 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact315 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact316 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic9 _ _ _ fact274 fact315 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact317 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h518 : Nonempty ℝ := condition260
  have _h519 : Nonempty ℝ := condition260
  propLogic93 _ _ fact316 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact318 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact319 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact320 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact321 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact318 fact320 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact322 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact323 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact324 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact322 fact324 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact326 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact325 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact321 fact326 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact328 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact329 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact328 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact330 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact322 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact331 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact332 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact333 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact334 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ _ fact329 fact332 fact333 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact335 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact334 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact336 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact337 : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact336 («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact338 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic31 _ _ _ _ fact329 fact337 fact334 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact339 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact340 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact339 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact341 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact342 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact343 : ¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact342 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact344 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact345 : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact344 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact346 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact338 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact347 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact348 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact349 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic102 _ _ _ fact348 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact350 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact349 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact351 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact352 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact353 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact354 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact355 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact354 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact356 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ _ fact351 fact353 fact355 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition357 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h577 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h577
theorem fact358 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h578 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition357
  propLogic103 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact359 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic50 _ _ _ fact356 fact358 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact360 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact361 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact360 fact320 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact362 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ fact323 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact363 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ _ fact337 fact362 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact364 : LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact361 fact363 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact365 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact341 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact367 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact368 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact367 fact360 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact369 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic13 _ _ _ _ _ fact366 fact368 fact369 fact355 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact371 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact370 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact373 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact374 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic9 _ _ _ fact351 fact342 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact375 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 _ _ _ fact319 fact374 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact376 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic11 _ _ _ _ _ _ _ _ fact366 fact360 fact372 fact368 fact373 fact375 fact341 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
theorem fact377 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ fact351 fact376 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact378 : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact377 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : ¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact375 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h619 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition357
  propLogic104 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact381 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic105 _ _ _ fact380 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact382 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ fact353 fact374 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact383 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact382 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact384 : SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact372 fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact385 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact386 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact387 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact386 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact388 : TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact385 fact387 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact389 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ fact323 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact390 : SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact369 fact389 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact391 : ¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact374 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact392 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact393 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact392 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact394 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic46 _ _ _ fact352 fact393 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact395 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact396 : ¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact395 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact397 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic48 _ _ _ fact333 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact398 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic17 _ _ _ _ fact372 fact353 fact344 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact399 : ¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact400 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic38 _ _ _ fact6 fact102 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact402 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ fact19 fact138 fact22 fact126 fact111 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact403 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic38 _ _ _ fact25 fact112 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact404 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact114 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact405 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact406 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact117 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact407 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact113 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact408 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact119 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact409 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic40 _ _ _ fact45 fact120 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact410 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact48 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact411 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact49 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact412 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact132 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact413 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact53 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact414 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic38 _ _ _ fact28 fact121 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact415 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic38 _ _ _ fact19 fact138 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact416 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic43 _ _ _ fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact417 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact136 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact418 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact135 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact419 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact139 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact420 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic38 _ _ _ fact58 fact140 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact421 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic44 _ _ _ fact141 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
theorem fact422 : Finite Bool :=
  have h704 : Finite Bool := inferInstance
  let : Finite Bool := h704
  (by
    let X := Bool
    let h_finite := h704
    exact (inferInstance))
theorem fact423 : CompactSpace Bool :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact424 : CompactSpace (ℕ → Bool) :=
  propLogic37 _ _ fact423 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact425 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact424 fact423 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact426 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact427 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact428 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact427 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact429 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact428 fact427 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact430 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact431 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic37 _ _ fact430 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact432 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact433 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact434 : SecondCountableTopology (ℕ → Bool) :=
  propLogic37 _ _ fact433 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact435 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact436 : T2Space Bool :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact437 : T1Space Bool :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact438 : T1Space (ℕ → Bool) :=
  propLogic37 _ _ fact437 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact439 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact440 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact441 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact442 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact443 : ¬(Subsingleton Bool) :=
  have h742 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h742
  (by
    let X := Bool
    let h_nontrivial := h742
    exact (not_subsingleton X))
theorem fact444 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic39 _ _ fact443 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact445 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic27 _ _ _ fact442 fact444 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition446 : Nonempty (ℕ → Bool) := by
  have h745 : Nonempty (ℕ → Bool) := inferInstance
  exact h745
theorem fact447 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h746 : Nonempty (ℕ → Bool) := condition446
  propLogic47 _ _ _ _ _ _ fact424 fact431 fact434 fact438 fact445 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact448 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact449 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic21 _ _ _ fact447 fact448 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact450 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact451 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic88 _ _ _ fact450 fact439 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact452 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic107 _ _ _ fact451 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact453 : RegularSpace Bool :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact454 : RegularSpace (ℕ → Bool) :=
  propLogic37 _ _ fact453 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact455 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic41 _ _ fact423 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact456 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact454 fact455 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact457 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact458 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact459 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact456 fact458 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact460 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact426 fact443 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact461 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic52 _ _ _ fact460 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact462 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic43 _ _ _ fact461 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact463 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact464 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact463 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact465 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact464 fact463 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact466 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic41 _ _ fact423 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact467 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact468 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact466 fact467 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact469 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact470 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact469 fact427 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact471 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact472 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact473 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact474 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact475 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact472 fact463 fact473 fact426 fact474 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact476 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact477 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact432 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact478 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact476 fact477 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact479 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact480 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact479 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact481 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic43 _ _ _ fact480 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact482 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic43 _ _ _ fact479 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact483 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic107 _ _ _ fact451 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact484 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact485 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact484 fact458 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact486 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact487 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact488 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact486 fact487 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact489 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact490 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact491 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact492 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact493 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic26 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition494 : Nonempty TopologyByExample.DisjointCubes := by
  have h824 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h824
theorem fact495 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h825 : Nonempty TopologyByExample.DisjointCubes := condition494
  propLogic7 _ _ fact473 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact496 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic13 _ _ _ _ _ fact489 fact490 fact493 fact495 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact497 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic43 _ _ _ fact496 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact498 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact471 fact433 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact499 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact472 fact463 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact500 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact501 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact500 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact502 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact501 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact503 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic16 _ _ _ _ fact471 fact502 fact476 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact504 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h845 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h844 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic0 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact426 h845
    exact h844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact505 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h846 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h843 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact504 h846
    exact h843
theorem fact506 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic16 _ _ _ _ fact433 fact505 fact477 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact507 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic38 _ _ _ fact503 fact506 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
