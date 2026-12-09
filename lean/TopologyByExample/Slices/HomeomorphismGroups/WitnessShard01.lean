/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
Generated witness proof shard 01 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private theorem fact0 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h2 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h3 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic42 _ _ _ Shared02.fact66 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h6 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h7 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic42 _ _ _ Shared02.fact59 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h11 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic42 _ _ _ Shared02.fact57 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h15 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic42 _ _ _ Shared02.fact52 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h18 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h19 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic42 _ _ _ Shared02.fact70 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact44 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact7 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact46 fact7 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact52 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic43 _ _ _ _ fact5 fact8 fact9 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact12 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact41 Shared02.fact60 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact29 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ _ fact16 fact11 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h44 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h45 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic44 _ _ _ Shared00.fact43 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact22 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact53 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h54 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h55 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic45 _ _ _ Shared02.fact54 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact47 Shared02.fact61 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact25 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h60 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic46 _ _ Shared00.fact37 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h63 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic45 _ _ _ Shared02.fact58 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared00.fact54 Shared02.fact69 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact20 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact17 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ Shared02.fact16 Shared02.fact13 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have h82 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h82
  have _h81 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h82
    exact (inferInstance))
  have _h83 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic48 _ _ _ _ _ Shared02.fact34 Shared02.fact35 Shared02.fact8 fact33 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have h87 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h87
  have _h86 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h87
    exact (inferInstance))
  have _h88 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  propLogic49 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact51 Shared02.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact37 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have h95 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h95
  have _h94 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h95
    exact (inferInstance))
  have _h96 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact38 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
private theorem fact39 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
private theorem fact40 : ¬(TotallySeparatedSpace Circle) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
private theorem fact41 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic52 _ _ _ fact37 fact41 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact44 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared02.fact40 Shared02.fact21 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact45 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared02.fact45 Shared02.fact25 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared02.fact41 Shared02.fact23 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared02.fact44 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared02.fact38 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact50 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared02.fact50 Shared02.fact27 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact51 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared02.fact49 Shared02.fact7 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact52 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared02.fact33 Shared02.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact53 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared02.fact43 Shared02.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact54 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared02.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact55 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared02.fact48 Shared02.fact28 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact20 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact17 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h144 : Nonempty Unit := inferInstance
  have _h145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic56 _ _ _ _ _ Shared03.fact36 Shared03.fact34 Shared02.fact8 fact33 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h148 : Nonempty Unit := inferInstance
  have _h149 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  propLogic57 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact52 Shared02.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact65 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h155 : Nonempty Unit := inferInstance
  have _h156 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact66 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic52 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact41 Shared02.fact21 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact70 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact44 Shared02.fact25 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h168 : Nonempty Unit := inferInstance
  have _h169 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic59 _ _ _ _ Shared03.fact36 Shared03.fact42 fact33 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact47 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact37 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact75 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact49 Shared02.fact27 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact76 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact48 Shared02.fact7 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact77 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact33 Shared02.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact78 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact43 Shared02.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact79 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared02.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact80 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared02.fact12 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact81 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact50 Shared02.fact28 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact82 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have h193 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h193
  have _h192 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h193
    exact (inferInstance))
  have _h194 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact83 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have h198 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h198
  have _h197 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h198
    exact (inferInstance))
  have _h199 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact20 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact84 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have h203 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h203
  have _h202 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h203
    exact (inferInstance))
  have _h204 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact17 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact85 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have h208 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h208
  have _h207 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h208
    exact (inferInstance))
  have _h209 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact86 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have h213 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h213
  have _h212 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h213
    exact (inferInstance))
  have _h214 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact87 : CompactSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact33 Shared02.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact88 : T2Space ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact49 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic12 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact90 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact42 Shared02.fact16 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact91 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact31 Shared02.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact92 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have h229 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h229
  have _h228 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h229
    exact (inferInstance))
  have _h230 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic61 _ _ _ Shared02.fact37 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact93 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have h234 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h234
  have _h233 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h234
    exact (inferInstance))
  have _h235 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ _ fact40 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic52 _ _ _ fact92 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact95 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have h240 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h240
  have _h239 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h240
    exact (inferInstance))
  have _h241 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic62 _ _ _ _ _ Shared02.fact16 Shared02.fact29 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact96 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact40 Shared02.fact21 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact97 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact45 Shared02.fact25 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact98 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have h249 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h249
  have _h248 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h249
    exact (inferInstance))
  have _h250 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic47 _ _ _ Shared02.fact23 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact99 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic63 _ _ _ _ _ Shared02.fact34 Shared02.fact24 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact100 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic64 _ _ _ _ _ Shared02.fact34 Shared02.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact101 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact30 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact102 : T1Space ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact50 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact103 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact43 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact104 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have h264 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h264
  have _h263 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h264
    exact (inferInstance))
  propLogic65 _ _ Shared02.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact105 : ¬(Finite ((Bool) × (Circle))) :=
  have h268 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h268
  have _h267 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h268
    exact (inferInstance))
  have _h269 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ _ Shared02.fact12 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact106 : T0Space ((Bool) × (Circle)) :=
  propLogic26 _ _ _ Shared02.fact48 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact0, fact1, fact2, fact3, fact4, fact10, fact11, fact12, fact13, fact14, fact15, fact17, fact18, fact19, fact20, fact21, fact22, fact9, fact23, fact16, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true fact15) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact9) (dec_false fact23) (dec_true fact16) (dec_true fact24) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact27, realises10⟩
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact28, fact29, fact30, fact31, fact32, fact34, fact35, fact36, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact37, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_false fact37) (dec_true fact53) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact56, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact65, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_false fact65) (dec_true fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact81, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact82, fact83, fact84, fact85, fact86, fact89, fact90, fact91, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact88, fact87, fact92, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_true fact102) (dec_true fact88) (dec_true fact87) (dec_false fact92) (dec_true fact103) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact106, realises23⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
