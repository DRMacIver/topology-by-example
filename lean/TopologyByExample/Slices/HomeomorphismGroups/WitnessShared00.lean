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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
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
theorem fact35 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact36 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact37 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact38 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact39 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact40 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact41 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact42 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact43 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact44 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic13 _ _ _ _ fact42 fact37 fact43 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition45 : Nonempty Circle := by
  have h69 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h69
theorem fact46 : ¬(Subsingleton Circle) :=
  have _h70 : Nonempty Circle := condition45
  propLogic11 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact47 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic14 _ _ _ fact35 fact46 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact48 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact49 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact50 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact51 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact52 : TopologicalSpace.SeparableSpace Circle :=
  propLogic15 _ _ _ fact42 fact37 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact53 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact48 fact52 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact54 : T0Space Circle :=
  propLogic15 _ _ _ fact52 fact41 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact55 : T2Space Circle :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact56 : T1Space Circle :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact58 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic11 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact59 : ¬(TotallySeparatedSpace Circle) :=
  propLogic11 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact61 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact62 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact63 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact64 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact66 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact65 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact68 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact69 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact70 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact71 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact72 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact73 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact74 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact75 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact76 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact77 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact72 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact78 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact79 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact81 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact82 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact83 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact84 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact85 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact86 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact82 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact87 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic17 _ _ _ _ _ fact81 fact85 fact79 fact86 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact88 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact89 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact90 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h121 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h120 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact88 fact89 h121
  exact h120
theorem fact91 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact92 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
theorem fact93 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition94 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h127 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h127
theorem fact95 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h128 : Nonempty TopologyByExample.OpenRigidDendrite := condition94
  propLogic11 _ _ fact92 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact96 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic18 _ _ _ fact78 fact95 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact97 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact98 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact99 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic19 _ _ _ fact97 fact95 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact100 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact101 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact102 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact103 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact102 fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact106 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact105 fact105 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact107 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact108 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact107 fact107 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact109 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact110 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact109 fact109 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact111 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact112 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact113 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact112 fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact114 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact115 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact116 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact115 fact115 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact117 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact114 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
