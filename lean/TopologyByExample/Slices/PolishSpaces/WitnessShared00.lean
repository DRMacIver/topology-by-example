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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated shared base-space witness facts (shard 00).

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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact2 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact3 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact7 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact8 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact10 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact12 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact13 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact14 : RegularSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact15 : T2Space Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact16 : T1Space Circle :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace Circle :=
  propLogic3 _ _ _ _ _ fact13 fact14 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (Circle)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact20 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact21 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact22 : SecondCountableTopology Circle :=
  propLogic4 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact19 fact22 fact14 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact24 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact25 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ _ fact3 fact24 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact27 : ¬(Subsingleton Circle) :=
  have _h39 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic8 _ _ _ fact0 fact27 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact29 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic9 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact31 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact33 : LocallyCompactSpace Circle :=
  propLogic1 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Circle)))
theorem fact34 : LocallyPathConnectedSpace Circle :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact35 : LocallyConnectedSpace Circle :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact36 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact37 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact38 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic8 _ _ _ fact29 fact27 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic10 _ _ _ fact32 fact25 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact40 : TopologicalSpace.SeparableSpace Circle :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact41 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact42 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic11 _ _ _ fact34 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact43 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact44 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic12 _ _ _ _ fact22 fact8 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact45 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic13 _ _ _ _ _ fact3 fact15 fact4 fact31 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact46 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact47 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact48 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact49 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact50 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact51 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact48 fact50 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact52 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact49 fact52 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact54 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact55 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact56 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact57 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact58 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact59 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact60 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact61 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact62 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic15 _ _ _ _ fact55 fact60 fact61 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact63 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact64 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact63 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact65 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h95 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h94 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact55 fact57 h95
  exact h94
theorem fact66 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact67 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic16 _ _ _ _ _ fact59 fact51 fact66 fact56 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact68 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact69 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact70 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic18 _ _ _ _ fact47 fact59 fact69 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact71 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic19 _ _ _ fact60 fact69 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact73 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact74 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ _ fact48 fact73 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact75 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic20 _ _ _ fact68 fact61 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact55 fact64 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact79 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
theorem fact81 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact82 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
theorem fact83 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact84 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact85 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
theorem fact86 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact87 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
theorem fact88 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact89 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
theorem fact90 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact91 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact92 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact93 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h138 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact84 fact92 fact93 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact95 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact96 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact95 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact97 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact98 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h150 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h149 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic21 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact83 fact95 h150
  exact h149
theorem fact100 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic22 _ _ _ _ _ fact91 fact81 fact97 fact93 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic20 _ _ _ fact83 fact93 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact102 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact103 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
theorem fact104 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic8 _ _ _ fact79 fact93 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact105 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact106 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ _ fact86 fact105 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact107 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic23 _ _ _ fact90 fact98 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact108 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact109 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact110 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic17 _ _ _ fact84 fact96 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact112 : BaireSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidRealPower)))
theorem fact113 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact114 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact113 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact115 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact116 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact117 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact118 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact119 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact120 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact121 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact113 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact122 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact123 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact124 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic4 _ _ _ fact115 fact122 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact125 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact126 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact127 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h194 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact128 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic19 _ _ _ fact125 fact127 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic24 _ _ _ _ _ fact120 fact124 fact112 fact128 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
theorem fact130 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ _ fact124 fact117 fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact132 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact133 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic26 _ _ _ _ fact124 fact132 fact131 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact134 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact133 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact135 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact123 fact121 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact136 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact136 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact138 : ¬(IndiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact139 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact140 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact141 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic20 _ _ _ fact119 fact127 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact143 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact142 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact144 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic27 _ _ _ fact124 fact113 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact145 : T2Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact146 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact147 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact148 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact139 fact113 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact149 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact120 fact138 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.RigidRealPower)))
theorem fact150 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
theorem fact151 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
theorem fact152 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
theorem fact154 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact155 : CompletelyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact156 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
theorem fact157 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact158 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
theorem fact159 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
theorem fact160 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic14 _ _ fact159 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact161 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
theorem fact162 : T2Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
theorem fact163 : T1Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
theorem fact164 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact165 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
theorem fact166 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic4 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact167 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
theorem fact168 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact169 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h258 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
theorem fact170 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic28 _ _ _ _ _ fact161 fact163 fact167 fact169 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact171 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
theorem fact172 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
theorem fact173 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic5 _ _ _ _ fact171 fact166 fact172 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact174 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
theorem fact175 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact176 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic29 _ _ _ _ _ fact150 fact162 fact175 fact160 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact177 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
theorem fact178 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic14 _ _ fact159 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact179 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact180 : LindelofSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact181 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h278 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h277 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact166 fact178 h278
  exact h277
theorem fact182 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
theorem fact183 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact184 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact185 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic18 _ _ _ _ fact150 fact162 fact184 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic20 _ _ _ fact183 fact169 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact187 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact188 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic12 _ _ _ _ fact166 fact155 fact173 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact189 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic10 _ _ _ fact180 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RigidSquare)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
