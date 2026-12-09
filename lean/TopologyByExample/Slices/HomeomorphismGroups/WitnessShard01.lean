/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.ConvexLocalArcs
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty ℝ := by
  have h2 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h4 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h4
private theorem fact2 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h3 : Nonempty ℝ := condition0
  have _h5 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic41 _ _ _ Shared01.fact33 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := condition0
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic41 _ _ _ Shared01.fact29 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := condition0
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic41 _ _ _ Shared01.fact27 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := condition0
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic41 _ _ _ Shared01.fact22 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := condition0
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic41 _ _ _ Shared01.fact38 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic42 _ _ _ Shared01.fact32 Shared01.fact39 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact23 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
private theorem fact10 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact25 fact11 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact31 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic43 _ _ _ _ fact8 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact16 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact20 Shared01.fact30 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact20 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact9 Shared01.fact26 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic18 _ _ _ fact20 fact15 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h50 : Nonempty ℝ := condition0
  have _h51 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic44 _ _ _ Shared00.fact21 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact26 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact32 Shared01.fact36 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h60 : Nonempty ℝ := condition0
  have _h61 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic45 _ _ _ Shared01.fact24 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact26 Shared01.fact31 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h66 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic46 _ _ Shared00.fact16 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h69 : Nonempty ℝ := condition0
  have _h70 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic45 _ _ _ Shared01.fact28 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic31 _ _ _ Shared00.fact33 Shared01.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact19 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact17 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic47 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic5 _ _ _ Shared02.fact16 Shared02.fact13 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty Bool := by
  have h88 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h88
  have h87 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h88
    exact (inferInstance))
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty Circle := by
  have h90 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h90
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h89 : Nonempty Bool := condition38
  have _h91 : Nonempty Circle := condition39
  propLogic48 _ _ _ _ _ Shared01.fact4 Shared01.fact5 Shared02.fact8 fact37 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nontrivial Circle := by
  have h95 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h95
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h94 : Nonempty Bool := condition38
  have _h96 : Nontrivial Circle := condition41
  propLogic49 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact21 Shared02.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact44 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h102 : Nonempty Bool := condition38
  have _h103 : Nonempty Circle := condition39
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact45 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
private theorem fact46 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
private theorem fact47 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
private theorem fact48 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ fact47 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic52 _ _ _ fact44 fact48 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic42 _ _ _ Shared01.fact10 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact52 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic42 _ _ _ Shared01.fact15 Shared02.fact21 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact53 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact11 Shared02.fact25 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact54 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic42 _ _ _ Shared01.fact14 Shared02.fact20 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact55 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic42 _ _ _ Shared01.fact8 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact57 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared01.fact20 Shared02.fact27 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared01.fact19 Shared02.fact7 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared01.fact3 Shared02.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared01.fact13 Shared02.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared02.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared02.fact18 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact63 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared01.fact18 Shared02.fact28 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact19 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact66 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact17 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty Unit := by
  have h151 : Nonempty Unit := inferInstance
  exact h151
private theorem fact70 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h152 : Nonempty Unit := condition69
  have _h153 : Nonempty Circle := condition39
  propLogic56 _ _ _ _ _ Shared03.fact38 Shared03.fact36 Shared02.fact8 fact37 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h156 : Nonempty Unit := condition69
  have _h157 : Nontrivial Circle := condition41
  propLogic57 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact54 Shared02.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact72 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact73 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h163 : Nonempty Unit := condition69
  have _h164 : Nonempty Circle := condition39
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact74 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ fact47 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic52 _ _ _ fact73 fact74 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact42 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact78 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact45 Shared02.fact21 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact79 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h176 : Nonempty Unit := condition69
  have _h177 : Nonempty Circle := condition39
  propLogic59 _ _ _ _ Shared03.fact38 Shared03.fact43 fact37 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact80 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact49 Shared02.fact20 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact39 Shared02.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact83 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact51 Shared02.fact27 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact84 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact52 Shared02.fact7 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact85 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact35 Shared02.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact86 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact44 Shared02.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact87 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared02.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact88 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared02.fact18 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact89 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic60 _ _ _ Shared03.fact50 Shared02.fact28 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h200 : Nonempty Bool := condition38
  have _h201 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h204 : Nonempty Bool := condition38
  have _h205 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact19 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact92 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h208 : Nonempty Bool := condition38
  have _h209 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact17 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact93 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h212 : Nonempty Bool := condition38
  have _h213 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact94 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h216 : Nonempty Bool := condition38
  have _h217 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact95 : CompactSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact3 Shared02.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact96 : T2Space ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact19 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact97 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic16 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact98 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact12 Shared02.fact16 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact99 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact1 Shared02.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact100 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h231 : Nonempty Bool := condition38
  have _h232 : Nonempty Circle := condition39
  propLogic61 _ _ _ Shared01.fact7 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact101 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h235 : Nonempty Bool := condition38
  have _h236 : Nonempty Circle := condition39
  propLogic51 _ _ _ fact47 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact102 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic52 _ _ _ fact100 fact101 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact103 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h240 : Nonempty Bool := condition38
  have _h241 : Nonempty Circle := condition39
  propLogic62 _ _ _ _ _ Shared02.fact16 Shared02.fact29 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact104 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact10 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact105 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact15 Shared02.fact21 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact106 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h248 : Nonempty Bool := condition38
  have _h249 : Nonempty Circle := condition39
  propLogic47 _ _ _ Shared02.fact25 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact107 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic63 _ _ _ _ _ Shared01.fact4 Shared02.fact20 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact108 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic64 _ _ _ _ _ Shared01.fact4 Shared02.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact109 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact0 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact110 : T1Space ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact20 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact111 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact13 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact112 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h262 : Nonempty Bool := condition38
  propLogic65 _ _ Shared02.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact113 : ¬(Finite ((Bool) × (Circle))) :=
  have _h265 : Nonempty Bool := condition38
  have _h266 : Nonempty Circle := condition39
  propLogic51 _ _ _ Shared02.fact18 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact114 : T0Space ((Bool) × (Circle)) :=
  propLogic42 _ _ _ Shared01.fact18 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact2, fact3, fact4, fact5, fact6, fact14, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact23, fact24, fact25, fact26, fact13, fact27, fact20, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_true fact26) (dec_true fact13) (dec_false fact27) (dec_true fact20) (dec_true fact28) (dec_false fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact31, realises10⟩
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact32, fact33, fact34, fact35, fact36, fact40, fact42, fact43, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact44, fact60, fact61, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact40) (dec_false fact42) (dec_false fact43) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_false fact44) (dec_true fact60) (dec_false fact61) (dec_false fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact63, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact70, fact71, fact72, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact73, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_false fact73) (dec_true fact86) (dec_false fact87) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact89, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact97, fact98, fact99, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact96, fact95, fact100, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_true fact96) (dec_true fact95) (dec_false fact100) (dec_true fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact114, realises23⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
