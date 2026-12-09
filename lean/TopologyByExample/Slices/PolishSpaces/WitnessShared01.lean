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
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.ManifoldArcs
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
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact8 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact10 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact11 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact12 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact13 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact14 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic62 _ _ _ _ _ fact11 fact14 fact5 fact15 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact18 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact21 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic20 _ _ _ _ _ fact17 fact4 fact19 fact20 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact22 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact22 fact14 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact24 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact25 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact27 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic26 _ _ _ _ fact11 fact19 fact27 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact31 : TopologyByExample.KCSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact32 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h48 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h47 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic27 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact24 h48
  exact h47
theorem fact33 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic28 _ _ _ _ _ fact18 fact5 fact17 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact35 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic30 _ _ _ _ fact1 fact18 fact36 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact38 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic31 _ _ _ fact19 fact36 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic32 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact42 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact14 fact9 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact44 : TopologyByExample.WellFilteredSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CombSpace)))
theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ fact11 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact47 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact48 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact49 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact50 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact51 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact52 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact53 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact54 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact54 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact56 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact57 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact60 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact61 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact62 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact63 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact64 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic39 _ _ _ fact46 fact63 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact65 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact66 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact67 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic21 _ _ _ fact61 fact66 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact68 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h95 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact69 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic61 _ _ _ _ _ fact65 fact47 fact67 fact68 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact70 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact71 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact72 : T1Space TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact73 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact74 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic31 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact75 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic24 _ _ _ fact64 fact56 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact78 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic19 _ _ _ _ fact60 fact51 fact53 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact79 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic23 _ _ _ fact61 fact55 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact80 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact81 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact82 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact83 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact84 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact85 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact84 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact86 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact87 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact82 fact85 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact89 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact90 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact91 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact92 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact93 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact94 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact95 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact96 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h134 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic26 _ _ _ _ fact90 fact95 fact96 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact98 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact99 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact84 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact100 : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact101 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact102 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact83 fact85 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact103 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact104 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic61 _ _ _ _ _ fact94 fact86 fact99 fact96 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic32 _ _ _ fact89 fact96 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact107 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact108 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact109 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ _ fact81 fact96 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact110 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic37 _ _ _ fact82 fact100 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact111 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ fact82 fact110 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact112 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact113 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact114 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic29 _ _ _ fact90 fact98 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact115 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact116 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact117 : CompactSpace Unit :=
  propLogic36 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact118 : Subsingleton Unit := inferInstance
theorem fact119 : DiscreteTopology Unit :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact121 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact122 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact123 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact124 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact125 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact126 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact127 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact128 : Finite Unit :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact129 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact130 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact131 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h196 : Nonempty Unit := inferInstance
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact132 : LocallyCompactSpace Unit :=
  propLogic39 _ _ _ fact124 fact116 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact133 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact134 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic55 _ _ fact131 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact135 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact136 : TopologyByExample.PunctiformSpace Unit :=
  propLogic63 _ _ _ fact116 fact135 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact137 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact138 : TopologicalSpace.SeparableSpace Unit :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact139 : SigmaCompactSpace Unit :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact140 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact141 : T1Space Unit :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact142 : TotallyDisconnectedSpace Unit :=
  propLogic21 _ _ _ fact116 fact140 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact143 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic19 _ _ _ _ fact137 fact123 fact126 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact144 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact145 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact146 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact147 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h223 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h224 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact146 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact148 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact149 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact148 fact148 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact150 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact151 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact150 fact150 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact152 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact153 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact154 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact155 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact156 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact157 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact156 fact156 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact158 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact159 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact160 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact161 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact162 : ¬(Subsingleton ℝ) :=
  have _h245 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact163 : ¬(DiscreteTopology ℝ) :=
  propLogic27 _ _ _ fact160 fact162 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact164 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h248 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact163 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact166 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact167 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact168 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact169 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact170 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact170 fact163 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact172 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic64 _ _ fact171 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact173 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact170 fact170 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact174 : LocallyCompactSpace ℝ :=
  propLogic39 _ _ _ fact160 fact155 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact175 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact174 fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact176 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact177 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact178 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact177 fact177 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact179 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact180 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic67 _ _ fact179 fact179 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact181 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact182 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h271 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h272 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic68 _ _ fact181 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact183 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic69 _ _ _ fact155 fact181 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact184 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h277 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h278 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic68 _ _ fact183 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact185 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact186 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact185 fact162 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact187 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h283 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h284 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact186 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact188 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact189 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact188 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact190 : LindelofSpace ℝ :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact191 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic37 _ _ _ fact150 fact190 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact192 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact150 fact191 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact193 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic65 _ _ fact192 fact192 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact194 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact191 fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact195 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact189 fact189 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact196 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact197 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h303 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h304 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact196 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic32 _ _ _ fact159 fact162 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h309 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h310 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact198 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact200 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact201 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h315 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h316 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact200 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact193 fact153 fact157 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact203 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact204 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic29 _ _ _ fact160 fact203 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact205 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h325 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h326 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ fact204 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact206 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact207 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact208 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact210 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact211 : CountablyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact212 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.PolCompactum)))
theorem fact213 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact214 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact215 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic34 _ _ _ _ fact213 fact214 fact210 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact217 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact218 : T2Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact219 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact220 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic70 _ _ _ _ _ fact217 fact214 fact219 fact216 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact221 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact222 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolCompactum)))
theorem fact223 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact224 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact225 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact226 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic3 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact227 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact228 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact229 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact230 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact231 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact232 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact229 fact232 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact234 : PerfectlyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact235 : CompletelyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact236 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact237 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact238 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact239 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact240 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact228 fact239 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact241 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ _ fact238 fact240 fact230 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact242 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact243 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact244 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact247 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact248 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact249 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact230 fact232 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact250 : LocallyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact251 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact252 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact253 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ _ _ fact251 fact231 fact252 fact247 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact254 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact255 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic30 _ _ _ _ fact227 fact251 fact254 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact256 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact257 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic23 _ _ _ fact248 fact244 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact258 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic24 _ _ _ fact250 fact244 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact260 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact261 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ _ fact240 fact235 fact241 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact262 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic25 _ _ _ _ _ fact227 fact251 fact229 fact243 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact264 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact265 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact266 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact267 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact268 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact264 fact267 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact269 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact270 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic33 _ _ _ _ fact268 fact266 fact269 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact271 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact272 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic34 _ _ _ _ fact268 fact271 fact270 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact273 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact274 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact275 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact276 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact277 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact278 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact279 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact280 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact281 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact282 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact283 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact284 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact285 : RegularSpace unitInterval :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact286 : BaireSpace unitInterval :=
  propLogic13 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact287 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact284 fact287 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact289 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact290 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h447 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h446 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact289 h447
    exact h446
theorem fact291 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact292 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact293 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact295 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact296 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact297 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact298 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact299 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact300 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact301 : T2Space unitInterval :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact302 : T1Space unitInterval :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact303 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact304 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic26 _ _ _ _ fact292 fact302 fact303 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact305 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact306 : LocallyCompactSpace unitInterval :=
  propLogic13 _ _ _ fact285 fact287 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact307 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact308 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact309 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact310 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic28 _ _ _ _ _ fact301 fact286 fact309 fact293 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact311 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact312 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact313 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic5 _ _ fact280 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact314 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic23 _ _ _ fact305 fact298 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact315 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact316 : SecondCountableTopology unitInterval :=
  propLogic21 _ _ _ fact283 fact315 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact317 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact318 : T0Space unitInterval :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact319 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact320 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic24 _ _ _ fact307 fact298 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact321 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact322 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic19 _ _ _ _ fact316 fact290 fact296 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact323 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic32 _ _ _ fact318 fact321 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
