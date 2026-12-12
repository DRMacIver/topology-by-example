/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
theorem fact1 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact2 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact6 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
theorem fact7 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact8 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ _ _ _ fact1 fact2 fact5 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact10 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
theorem fact11 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact12 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
theorem fact13 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact14 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact15 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact12 fact14 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact16 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact17 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact18 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact19 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic6 _ _ _ fact18 fact6 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact19 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact21 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact5 fact16 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact22 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ _ fact17 fact16 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact23 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact24 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact25 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic10 _ _ _ _ fact1 fact5 fact15 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact26 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact27 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact28 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact29 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ fact9 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact30 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic12 _ _ _ fact12 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact31 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact32 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact33 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic12 _ _ _ fact12 fact32 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact34 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact35 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact36 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact37 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact38 : T0Space Bool :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact39 : T0Space (ℕ → Bool) :=
  propLogic13 _ _ fact38 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact40 : ¬(Subsingleton Bool) :=
  have h71 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h71
  (by
    let X := Bool
    let h_nontrivial := h71
    exact (not_subsingleton X))
theorem fact41 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic14 _ _ fact40 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact42 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic15 _ _ _ _ fact35 fact39 fact41 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact43 : Finite Bool :=
  have h77 : Finite Bool := inferInstance
  let : Finite Bool := h77
  (by
    let X := Bool
    let h_finite := h77
    exact (inferInstance))
theorem fact44 : CompactSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact45 : CompactSpace (ℕ → Bool) :=
  propLogic13 _ _ fact44 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact46 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact47 : T2Space Bool :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact48 : T2Space (ℕ → Bool) :=
  propLogic13 _ _ fact47 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact49 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic16 _ _ _ fact45 fact48 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic13 _ _ fact50 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact52 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact53 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact54 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact55 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact56 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic8 _ _ _ fact56 fact52 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem fact58 : ¬(Finite (ℕ → Bool)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact61 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic17 _ _ _ fact36 fact40 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact63 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic18 _ _ fact62 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact64 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic13 _ _ fact46 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact65 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact66 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ fact65 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact67 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact68 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact69 : SecondCountableTopology (ℕ → Bool) :=
  propLogic13 _ _ fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact70 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic19 _ _ _ _ _ fact66 fact51 fact69 fact41 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact71 : T1Space Bool :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact72 : T1Space (ℕ → Bool) :=
  propLogic13 _ _ fact71 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact74 : TotallyDisconnectedSpace Bool :=
  propLogic20 _ _ _ _ fact44 fact67 fact73 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact75 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic13 _ _ fact74 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact76 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact77 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact78 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact79 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact80 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact81 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact82 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact83 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact84 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic21 _ _ _ _ fact83 fact78 fact84 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition86 : Nonempty Circle := by
  have h140 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h140
theorem fact87 : ¬(Subsingleton Circle) :=
  have _h141 : Nonempty Circle := condition86
  propLogic11 _ _ fact81 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact88 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic17 _ _ _ fact76 fact87 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact89 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact90 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact91 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact92 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact93 : TopologicalSpace.SeparableSpace Circle :=
  propLogic22 _ _ _ fact83 fact78 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact94 : T0Space Circle :=
  propLogic22 _ _ _ fact93 fact82 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact95 : T2Space Circle :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact96 : T1Space Circle :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact97 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact98 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic11 _ _ fact92 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact99 : ¬(TotallySeparatedSpace Circle) :=
  propLogic11 _ _ fact98 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact100 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact101 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact102 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact103 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact104 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact105 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact104 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ fact103 fact105 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact107 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact108 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact109 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact110 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact109 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact112 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact113 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact114 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ fact113 fact105 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact115 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact116 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact117 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact118 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact119 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact120 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact121 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact120 fact120 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact123 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact124 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact123 fact123 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact125 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact126 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact125 fact125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact127 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact128 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact127 fact127 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact129 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact130 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact131 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact130 fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact132 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact133 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact134 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact133 fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact135 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ fact132 fact132 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
