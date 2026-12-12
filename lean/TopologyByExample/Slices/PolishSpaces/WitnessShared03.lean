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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalTangentDisc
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
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
theorem fact0 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact0 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact3 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact2 fact3 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact6 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact2 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact7 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact8 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact9 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact10 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact9 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact11 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact12 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ _ fact10 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact13 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact14 : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact13 («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact15 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic31 _ _ _ _ fact10 fact14 fact12 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact16 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact19 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic102 _ _ _ fact18 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition20 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h32 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h32
theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h33 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition20
  propLogic103 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact22 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ fact0 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact23 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ _ fact14 fact22 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h40 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition20
  propLogic104 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact25 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact26 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact25 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact27 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic41 _ _ fact0 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact28 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact29 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic37 _ _ fact28 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact30 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact31 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact32 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact33 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact34 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact35 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact37 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact38 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact39 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact40 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact41 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact44 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact45 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact46 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact47 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact48 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic24 _ _ _ fact30 fact47 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact49 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact50 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact51 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic26 _ _ _ fact45 fact50 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition52 : Nonempty TopologyByExample.DisjointCubes := by
  have h72 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h72
theorem fact53 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h73 : Nonempty TopologyByExample.DisjointCubes := condition52
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic13 _ _ _ _ _ fact49 fact31 fact51 fact53 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact55 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact56 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact57 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact58 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact59 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic15 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact60 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic33 _ _ _ fact48 fact40 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact62 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact63 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic16 _ _ _ _ fact44 fact35 fact37 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact64 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic53 _ _ _ fact45 fact39 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact65 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact66 : Finite Bool :=
  have h94 : Finite Bool := inferInstance
  let : Finite Bool := h94
  (by
    let X := Bool
    let h_finite := h94
    exact (inferInstance))
theorem fact67 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact68 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact69 : CompactSpace Bool :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact70 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact72 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h105 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h104 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic0 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact70 h105
    exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact73 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h106 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h103 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact72 h106
    exact h103
theorem fact74 : ¬(Subsingleton Bool) :=
  have h109 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h109
  (by
    let X := Bool
    let h_nontrivial := h109
    exact (not_subsingleton X))
theorem fact75 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact70 fact74 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact76 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact77 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact76 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact78 : Countable Bool :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact79 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact80 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact81 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact82 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact83 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact65 fact74 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact85 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact86 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact87 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic88 _ _ _ fact86 fact65 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact88 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact70 fact74 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact89 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact90 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact91 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact92 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact93 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic36 _ _ fact87 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact94 : TotallyDisconnectedSpace Bool :=
  propLogic45 _ _ _ _ fact69 fact80 fact79 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact95 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact96 : RegularSpace Bool :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact97 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic109 _ _ _ fact88 fact65 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact98 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact99 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact100 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact101 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact102 : T2Space Bool :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact103 : T1Space Bool :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact104 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact105 : TotallySeparatedSpace Bool :=
  propLogic57 _ _ _ fact101 fact75 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact106 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic16 _ _ _ _ fact98 fact73 fact81 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact107 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
theorem fact109 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact110 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
theorem fact111 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact112 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact113 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact114 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
theorem fact115 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact116 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
theorem fact117 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
theorem fact118 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
theorem fact119 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
theorem fact120 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic35 _ _ _ _ fact118 fact113 fact119 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact121 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact122 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic31 _ _ _ _ fact118 fact121 fact120 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact123 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact124 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact125 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
theorem fact126 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
theorem fact127 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
theorem fact128 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact129 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ _ _ fact115 fact128 fact129 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact131 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact132 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h200 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * -
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h199 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact118 fact125 h200
  exact h199
theorem fact133 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact134 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic1 _ _ _ fact121 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact135 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
theorem fact136 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic24 _ _ _ fact108 fact135 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact137 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact138 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic28 _ _ _ _ _ fact127 fact109 fact137 fact116 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact139 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact140 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic10 _ _ _ fact110 fact139 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact141 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic15 _ _ _ fact128 fact139 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact142 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic33 _ _ _ fact136 fact124 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact144 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact145 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic17 _ _ _ _ fact118 fact128 fact125 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
theorem fact146 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact147 : ¬(Finite ℕ) :=
  have h229 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h229
  (by
    let X := ℕ
    let h_infinite := h229
    exact (Infinite.not_finite))
theorem fact148 : ¬(CompactSpace ℕ) :=
  propLogic19 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition149 : Nonempty (ℕ → Bool) := by
  have h231 : Nonempty (ℕ → Bool) := inferInstance
  exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition150 : Nonempty ℕ := by
  have h234 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h234
  have h233 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h234
    exact (inferInstance))
  exact h233
theorem fact151 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h232 : Nonempty (ℕ → Bool) := condition149
  have _h235 : Nonempty ℕ := condition150
  propLogic44 _ _ _ fact148 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact71 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact155 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact156 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h245 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h244 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact155 h245
    exact h244
theorem fact157 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have _h246 : Nonempty ℕ := condition150
  propLogic110 _ _ _ fact146 fact156 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact158 : CompactSpace (ℕ → Bool) :=
  propLogic37 _ _ fact69 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact159 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic37 _ _ fact107 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact160 : SecondCountableTopology (ℕ → Bool) :=
  propLogic37 _ _ fact98 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact161 : T1Space (ℕ → Bool) :=
  propLogic37 _ _ fact103 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact162 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact163 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic39 _ _ fact74 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact164 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic27 _ _ _ fact162 fact163 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h264 : Nonempty (ℕ → Bool) := condition149
  propLogic47 _ _ _ _ _ _ fact158 fact159 fact160 fact161 fact164 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact166 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic111 _ _ _ _ _ fact165 fact146 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact167 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact168 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact169 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact170 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact171 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact168 fact170 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact172 : Countable ℕ :=
  have h277 : Countable ℕ := inferInstance
  let : Countable ℕ := h277
  (by
    let X := ℕ
    let h_countable := h277
    exact (inferInstance))
theorem fact173 : LindelofSpace ℕ :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact174 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic79 _ _ _ _ _ fact158 fact173 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact175 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact176 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact159 fact175 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact177 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact174 fact176 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact178 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h286 : Nonempty ℕ := condition150
  propLogic80 _ _ fact163 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact179 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact180 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact160 fact179 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact181 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact182 : T2Space ℕ :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact183 : T1Space ℕ :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact184 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact161 fact183 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact185 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic25 _ _ _ _ fact176 fact180 fact184 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
theorem fact186 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact187 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact188 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact189 : T0Space ℕ :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact190 : TotallySeparatedSpace ℕ :=
  propLogic20 _ _ _ fact175 fact189 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact191 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact192 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h315 : Nonempty (ℕ → Bool) := condition149
  have _h316 : Nonempty ℕ := condition150
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ fact187 fact172 fact191 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact193 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic43 _ _ _ fact164 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact194 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h321 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h320 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic25 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact176 fact180 fact184 h321
    exact h320
theorem fact195 : RegularSpace (ℕ → Bool) :=
  propLogic37 _ _ fact96 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact196 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic41 _ _ fact69 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact197 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact195 fact196 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact198 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact199 : LocallyCompactSpace ℕ :=
  propLogic20 _ _ _ fact198 fact169 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact200 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact201 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic52 _ _ _ fact75 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact202 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h337 : Nonempty (ℕ → Bool) := condition149
  have _h338 : Nonempty ℕ := condition150
  propLogic43 _ _ _ fact201 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact203 : T2Space (ℕ → Bool) :=
  propLogic37 _ _ fact102 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact204 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact205 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic41 _ _ fact69 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact206 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ _ _ fact203 fact204 fact205 fact206 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact208 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact209 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic88 _ _ _ fact188 fact208 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact210 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic36 _ _ fact209 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic40 _ _ _ fact207 fact210 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact212 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic56 _ _ _ _ _ fact159 fact152 fact160 fact163 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact213 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h357 : Nonempty (ℕ → Bool) := condition149
  have _h358 : Nonempty ℕ := condition150
  propLogic81 _ _ _ fact212 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact214 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic39 _ _ fact74 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact215 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h363 : Nonempty (ℕ → Bool) := condition149
  have _h364 : Nonempty ℕ := condition150
  propLogic43 _ _ _ fact214 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact216 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact99 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact217 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact218 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact219 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact220 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact205 fact219 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact221 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic37 _ _ fact94 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact222 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact221 fact191 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact223 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic37 _ _ fact104 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact224 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic24 _ _ _ fact172 fact183 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact225 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic21 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact226 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic16 _ _ _ _ fact180 fact157 fact171 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact227 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact228 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact229 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact230 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact227 fact229 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact231 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact230 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact234 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact235 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact236 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition237 : Nonempty (ℕ → unitInterval) := by
  have h401 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h403 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h403
theorem fact239 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h402 : Nonempty (ℕ → unitInterval) := condition237
  have _h404 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic44 _ _ _ fact236 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact240 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact241 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact242 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact241 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact243 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact244 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact245 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact242 fact244 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact246 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact247 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact248 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic37 _ _ fact247 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact249 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact227 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact250 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact251 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact252 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact253 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic35 _ _ _ _ fact248 fact251 fact252 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact254 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h427 : Nonempty (ℕ → unitInterval) := condition237
  have _h428 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact253 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact255 : RegularSpace unitInterval :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact256 : RegularSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact255 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact257 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact248 fact256 fact253 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact258 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact259 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h439 : Nonempty (ℕ → unitInterval) := condition237
  have _h440 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact258 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact261 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact260 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact262 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic39 _ _ fact261 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact263 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h447 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic80 _ _ fact262 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact264 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact265 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact267 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact268 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic33 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact269 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact268 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact270 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact271 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact272 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact273 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic33 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact274 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h464 : Nonempty (ℕ → unitInterval) := condition237
  have _h465 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic113 _ _ _ fact269 fact273 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact275 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h468 : Nonempty (ℕ → unitInterval) := condition237
  have _h469 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact257 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact276 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact277 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic77 _ _ _ fact276 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact278 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact279 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact280 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic27 _ _ _ fact279 fact262 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact281 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic43 _ _ _ fact280 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact282 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact283 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h480 : Nonempty (ℕ → unitInterval) := condition237
  have _h481 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic77 _ _ _ fact282 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact285 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact286 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic97 _ _ _ fact285 fact241 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact287 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact288 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact289 : T2Space unitInterval :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact290 : T2Space (ℕ → unitInterval) :=
  propLogic37 _ _ fact289 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact291 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact292 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic41 _ _ fact228 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact293 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact294 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic28 _ _ _ _ _ fact290 fact291 fact292 fact293 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic40 _ _ _ fact294 fact295 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact297 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact298 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact299 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact298 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact300 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact299 fact243 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact301 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact302 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h512 : Nonempty (ℕ → unitInterval) := condition237
  have _h513 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact301 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact303 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact304 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h516 : Nonempty (ℕ → unitInterval) := condition237
  have _h517 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact303 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact305 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic39 _ _ fact261 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact306 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h522 : Nonempty (ℕ → unitInterval) := condition237
  have _h523 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic43 _ _ _ fact305 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact307 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact308 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact309 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic30 _ _ fact308 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact310 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic26 _ _ _ fact307 fact309 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact311 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact248 fact310 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact312 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic30 _ _ fact266 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact313 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic37 _ _ fact312 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact314 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact313 fact309 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact315 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact316 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact292 fact315 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact317 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact318 : T1Space unitInterval :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact319 : T1Space (ℕ → unitInterval) :=
  propLogic37 _ _ fact318 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact320 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact321 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact322 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact319 fact321 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact323 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact290 fact320 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact324 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact325 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact326 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact325 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact327 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h560 : Nonempty (ℕ → unitInterval) := condition237
  have _h561 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic43 _ _ _ fact326 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact328 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h564 : Nonempty (ℕ → unitInterval) := condition237
  have _h565 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic43 _ _ _ fact269 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact329 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact325 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact330 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact329 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact331 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h572 : Nonempty (ℕ → unitInterval) := condition237
  have _h573 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic43 _ _ _ fact330 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact332 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h576 : Nonempty (ℕ → unitInterval) := condition237
  have _h577 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic81 _ _ _ fact252 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact333 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h580 : Nonempty (ℕ → unitInterval) := condition237
  have _h581 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic44 _ _ _ fact235 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact334 : T0Space unitInterval :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact335 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic14 _ _ _ fact334 fact329 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact336 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic54 _ _ fact335 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact337 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h590 : Nonempty (ℕ → unitInterval) := condition237
  have _h591 : Nonempty TopologyByExample.RationalTangentDisc := condition238
  propLogic43 _ _ _ fact336 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact338 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact339 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact338 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact340 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact341 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact342 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact343 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact344 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact345 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact346 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ _ _ _ _ fact4 fact25 fact343 fact344 fact345 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact347 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
theorem fact348 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact349 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ _ fact348 fact9 fact13 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact350 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact352 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact353 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact354 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic27 _ _ _ fact353 fact350 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact355 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact356 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact357 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic28 _ _ _ _ _ fact355 fact339 fact356 fact352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact358 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact340 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic96 _ _ _ fact28 fact358 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact360 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact0 fact18 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact361 : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ fact353 fact358 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact362 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact363 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic15 _ _ _ fact362 fact18 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact364 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact365 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic16 _ _ _ _ fact9 fact342 fact349 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic17 _ _ _ _ fact9 fact362 fact351 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact368 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact367 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact369 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact370 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact369 fact369 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
theorem fact371 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
theorem fact372 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact373 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact374 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact373 fact373 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact375 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact376 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact375 fact375 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
theorem fact377 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact372 fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
theorem fact378 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact379 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact378 fact378 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact380 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact381 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact380 fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
theorem fact382 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact383 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact384 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact385 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact386 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact387 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition388 : Nonempty ℝ := by
  have h669 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h669
theorem fact389 : ¬(Subsingleton ℝ) :=
  have _h670 : Nonempty ℝ := condition388
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact390 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact386 fact389 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact391 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27 _ _ _ fact384 fact390 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact392 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic91 _ _ fact391 fact391 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact393 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact394 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h676 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h675 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogic114 (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) fact393 fact393 fact367 fact367 h676
    exact h675
theorem fact395 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact396 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact397 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact396 fact396 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact398 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact399 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact398 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact400 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact401 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
theorem fact402 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact403 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact404 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact403 fact403 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact405 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact406 : T2Space ℝ :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact407 : T1Space ℝ :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact408 : T1Space (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact407 fact407 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact409 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact410 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact411 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic14 _ _ _ fact385 fact389 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact412 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact413 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact414 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact415 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h712 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h711 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact393 h712
    exact h711
theorem fact416 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic16 _ _ _ _ fact402 fact415 fact373 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact417 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic90 _ _ fact416 fact416 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact418 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact367 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact419 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic9 _ _ _ fact386 fact418 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact420 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic93 _ _ fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact421 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact422 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact423 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact424 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact425 : LocallyCompactSpace ℝ :=
  propLogic24 _ _ _ fact386 fact372 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact426 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact427 : RegularSpace ℝ :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact428 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic101 _ _ _ fact372 fact400 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact429 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact421 fact389 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact430 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact431 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact430 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact432 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic44 _ _ _ fact148 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact433 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact152 fact153 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact434 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h740 : Nonempty (ℕ → Bool) := condition149
  have _h741 : Nonempty ℕ := condition150
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact435 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h745 : Nonempty (ℕ → Bool) := condition149
  have _h746 : Nonempty ℕ := condition150
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact436 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact435 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact437 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact438 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic21 _ _ _ fact165 fact437 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact439 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact168 fact170 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact440 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact441 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact442 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact440 fact441 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact443 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic43 _ _ _ fact163 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact444 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact167 fact169 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact445 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact446 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact447 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact445 fact446 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact448 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact434 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact449 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact450 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact187 fact449 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact451 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic107 _ _ _ fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact452 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact159 fact175 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact453 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact160 fact179 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact454 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact161 fact183 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact455 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h786 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h779 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic25 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact452 fact453 fact454 h786
    exact h779
theorem fact456 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact197 fact199 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact457 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic43 _ _ _ fact201 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact458 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic43 _ _ _ fact207 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact459 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact216 fact217 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact460 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact205 fact219 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact461 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact221 fact191 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact462 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic16 _ _ _ _ fact160 fact156 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact463 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h805 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h804 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact146 h805
    exact h804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact464 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h806 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h803 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact463 h806
    exact h803
theorem fact465 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic16 _ _ _ _ fact179 fact464 fact170 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact466 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic38 _ _ _ fact462 fact465 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
