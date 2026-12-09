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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.SineCurveArcs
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
theorem fact0 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact1 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact2 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact3 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact5 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact6 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact7 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact8 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact9 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic103 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact10 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic13 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact11 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic104 _ _ _ _ fact0 fact9 fact10 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
theorem fact12 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact13 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact14 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic0 _ _ _ fact13 fact2 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact15 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact16 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact17 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact18 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact19 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic28 _ _ _ _ fact5 fact18 fact19 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact21 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic105 _ _ _ _ fact0 fact18 fact19 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact22 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact23 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic32 _ _ _ fact22 fact2 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact24 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic106 _ _ _ _ fact18 fact1 fact9 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact26 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic15 _ _ _ fact17 fact1 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact27 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic107 _ _ _ _ _ fact5 fact17 fact26 fact19 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic32 _ _ _ fact5 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact31 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic19 _ _ _ fact1 fact17 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic32 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact34 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
theorem fact36 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact37 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
theorem fact38 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact39 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact40 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
theorem fact41 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact42 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
theorem fact43 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact44 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
theorem fact45 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact46 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact47 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition48 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := by
  have h75 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  exact h75
theorem fact49 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h76 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := condition48
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact50 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic28 _ _ _ _ fact39 fact47 fact49 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact51 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact52 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact53 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact54 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact55 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h88 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h87 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic103 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact38 fact51 h88
  exact h87
theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic29 _ _ _ _ _ fact46 fact36 fact53 fact49 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact57 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic30 _ _ _ fact38 fact49 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact58 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact59 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
theorem fact60 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic24 _ _ _ fact34 fact49 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact61 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact62 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic9 _ _ _ fact41 fact61 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact63 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic31 _ _ _ fact45 fact54 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact64 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact65 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact66 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic32 _ _ _ fact39 fact52 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact67 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact68 : Finite Bool :=
  have h111 : Finite Bool := inferInstance
  let : Finite Bool := h111
  (by
    let X := Bool
    let h_finite := h111
    exact (inferInstance))
theorem fact69 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact70 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact72 : BaireSpace Bool :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact73 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact74 : CompactSpace Bool :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact75 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact76 : PerfectlyNormalSpace Bool :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact77 : CompletelyNormalSpace Bool :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact78 : ¬(Subsingleton Bool) :=
  have h130 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h130
  (by
    let X := Bool
    let h_nontrivial := h130
    exact (not_subsingleton X))
theorem fact79 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact70 fact78 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact80 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact81 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact82 : Countable Bool :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact83 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact84 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact85 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact86 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact87 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact88 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic24 _ _ _ fact67 fact78 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact89 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact90 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact91 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic43 _ _ _ fact90 fact67 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact92 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic24 _ _ _ fact70 fact78 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact93 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact94 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h159 : (DiscreteTopology Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1 h2
      let : DiscreteTopology Bool := h1
      let : Countable Bool := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h158 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic31 (Countable Bool) (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact70 fact82 h159
    exact h158
theorem fact95 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact96 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic44 _ _ fact91 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact98 : TotallyDisconnectedSpace Bool :=
  propLogic48 _ _ _ _ fact74 fact84 fact83 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact99 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact100 : RegularSpace Bool :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact101 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic108 _ _ _ fact92 fact67 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact102 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact103 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact104 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact105 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact106 : T2Space Bool :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact107 : T1Space Bool :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact108 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact109 : TotallySeparatedSpace Bool :=
  propLogic94 _ _ _ fact105 fact79 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact110 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic20 _ _ _ _ fact102 fact77 fact85 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact111 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact112 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact113 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact114 : CompactSpace Unit :=
  propLogic34 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact115 : Subsingleton Unit := inferInstance
theorem fact116 : DiscreteTopology Unit :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact118 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact119 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact120 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact121 : PreconnectedSpace Unit :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact122 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact123 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact124 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact125 : Finite Unit :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact126 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact127 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition128 : Nonempty Unit := by
  have h221 : Nonempty Unit := inferInstance
  exact h221
theorem fact129 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h222 : Nonempty Unit := condition128
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact130 : LocallyCompactSpace Unit :=
  propLogic19 _ _ _ fact121 fact113 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact131 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic44 _ _ fact129 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact133 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact134 : TopologyByExample.PunctiformSpace Unit :=
  propLogic109 _ _ _ fact113 fact133 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact135 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact136 : TopologicalSpace.SeparableSpace Unit :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact137 : SigmaCompactSpace Unit :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact138 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact139 : T1Space Unit :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact140 : TotallyDisconnectedSpace Unit :=
  propLogic9 _ _ _ fact113 fact138 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact141 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic20 _ _ _ _ fact135 fact120 fact123 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact142 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact143 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact145 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact147 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact149 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact151 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact152 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact153 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact154 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact155 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact156 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact157 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic9 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact158 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact159 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact160 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact161 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact162 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic21 _ _ _ _ _ fact157 fact158 fact160 fact161 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact163 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact164 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic22 _ _ _ _ fact163 fact153 fact158 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact165 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact166 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ fact143 fact165 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact167 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
theorem fact168 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h282 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h282
theorem fact170 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h283 : Nonempty TopologyByExample.OpenRigidDendrite := condition169
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ _ fact152 fact160 fact170 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact172 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic53 _ _ _ _ _ fact159 fact145 fact157 fact150 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic30 _ _ _ fact151 fact170 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact175 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact176 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic110 _ _ _ _ fact160 fact142 fact170 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact177 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact178 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact179 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact180 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic20 _ _ _ _ fact153 fact149 fact164 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact181 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic90 _ _ _ _ fact153 fact160 fact167 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact182 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact182 fact182 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact184 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact185 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact186 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact187 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact186 fact186 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact188 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact189 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact188 fact188 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact190 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact185 fact185 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact191 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact192 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact191 fact191 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact193 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact194 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact193 fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact195 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact196 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact197 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact198 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact199 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact200 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition201 : Nonempty ℝ := by
  have h334 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h334
theorem fact202 : ¬(Subsingleton ℝ) :=
  have _h335 : Nonempty ℝ := condition201
  propLogic5 _ _ fact200 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact203 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact199 fact202 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic25 _ _ _ fact197 fact203 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic63 _ _ fact204 fact204 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact206 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact207 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact208 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact207 fact207 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact209 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact211 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact212 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact211 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact213 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact214 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact215 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact214 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact216 : LindelofSpace ℝ :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact217 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic31 _ _ _ fact213 fact216 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact218 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact217 fact217 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact219 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact220 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h361 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h360 : T2Space ℝ := propLogic4 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact219 h361
    exact h360
theorem fact221 : T1Space ℝ :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact222 : T1Space (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact221 fact221 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact223 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact211 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact224 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact225 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic30 _ _ _ fact198 fact202 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact227 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact228 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact227 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact229 : SecondCountableTopology ℝ :=
  propLogic9 _ _ _ fact213 fact217 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact230 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h381 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h380 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact219 h381
    exact h380
theorem fact231 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic20 _ _ _ _ fact229 fact230 fact186 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact232 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic111 _ _ fact231 fact231 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact233 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact234 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact233 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact235 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic32 _ _ _ fact199 fact234 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact236 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic61 _ _ fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact237 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact238 : BaireSpace ℝ :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact239 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact240 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact241 : LocallyCompactSpace ℝ :=
  propLogic19 _ _ _ fact199 fact185 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact242 : RegularSpace ℝ :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact243 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic81 _ _ _ fact185 fact211 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact244 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic24 _ _ _ fact237 fact202 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact245 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact246 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact247 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact248 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact249 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact250 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact251 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact252 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact253 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact254 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact255 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h412 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h411 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact253 fact254 h412
  exact h411
theorem fact256 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic28 _ _ _ _ fact245 fact252 fact255 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact257 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact258 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact259 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact260 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact261 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact262 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic90 _ _ _ _ fact253 fact258 fact254 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact263 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact264 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic92 _ _ _ _ _ fact257 fact258 fact261 fact263 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact265 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact266 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact267 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact268 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic21 _ _ _ _ _ fact265 fact266 fact258 fact267 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact269 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact270 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic22 _ _ _ _ fact269 fact253 fact266 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact271 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact272 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic10 _ _ _ fact266 fact271 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact273 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact274 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic19 _ _ _ fact246 fact273 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact275 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic112 _ _ _ _ _ fact265 fact266 fact258 fact262 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact276 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact253 fact256 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact277 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic113 _ _ _ _ fact252 fact271 fact262 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact278 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ _ fact274 fact263 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic20 _ _ _ _ fact253 fact249 fact270 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact281 fact71 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact283 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact284 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact286 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact287 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic114 _ _ _ _ _ _ _ _ _ _ fact284 fact103 fact285 fact70 fact286 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact288 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact289 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact288 fact85 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact290 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact291 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact292 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic40 _ _ _ fact291 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact293 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic40 _ _ _ fact290 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact294 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic57 _ _ _ fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact295 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact296 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact295 fact95 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact297 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact298 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact297 fact96 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact299 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact300 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact301 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact302 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact303 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic9 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition304 : Nonempty TopologyByExample.DisjointCubes := by
  have h487 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h487
theorem fact305 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h488 : Nonempty TopologyByExample.DisjointCubes := condition304
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic29 _ _ _ _ _ fact299 fact300 fact303 fact305 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact307 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic40 _ _ _ fact306 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact308 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact283 fact102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact309 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact284 fact103 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact310 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact311 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact312 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact313 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic20 _ _ _ _ fact283 fact312 fact288 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact314 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic56 _ _ _ fact313 fact110 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact315 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact316 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact315 fact315 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact317 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact318 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact319 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic10 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact320 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact319 fact319 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact321 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact322 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact323 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact322 fact322 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact324 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact325 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact324 fact324 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact326 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact321 fact321 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact327 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact328 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact327 fact327 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact329 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact330 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact329 fact329 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact331 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact332 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact333 : T2Space unitInterval :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact334 : T1Space unitInterval :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact335 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact336 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact337 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic28 _ _ _ _ fact332 fact334 fact336 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact338 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic63 _ _ fact337 fact337 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact339 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact340 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h543 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h542 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic115 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact315 fact315 fact339 fact339 h543
    exact h542
theorem fact341 : RegularSpace unitInterval :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact342 : LocallyCompactSpace unitInterval :=
  propLogic10 _ _ _ fact341 fact318 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact343 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact342 fact342 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact344 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact345 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact346 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact347 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact346 fact346 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact348 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact349 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic61 _ _ fact348 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact350 : CountablyCompactSpace unitInterval :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact351 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact352 : SecondCountableTopology unitInterval :=
  propLogic9 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact353 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact354 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact353 fact353 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact355 : SigmaCompactSpace unitInterval :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact356 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact355 fact355 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact357 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact334 fact334 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact358 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact348 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact359 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic61 _ _ fact358 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact360 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact361 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact360 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact362 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic13 _ _ _ fact345 fact361 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic61 _ _ fact362 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact364 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact365 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic61 _ _ fact364 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact366 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h591 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h590 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact339 h591
    exact h590
theorem fact367 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic20 _ _ _ _ fact352 fact366 fact322 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact368 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic111 _ _ fact367 fact367 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact369 : T0Space unitInterval :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact370 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic30 _ _ _ fact369 fact364 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact371 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic61 _ _ fact370 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
